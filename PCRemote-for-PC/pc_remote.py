"""
PC Remote (PC side) - full remote control of this Windows PC from the PC Remote
Android app, from anywhere (Wi-Fi or mobile data).

How it connects: the PC keeps a live connection to two free public MQTT
servers (so one being down doesn't matter); the phone app connects to one of
them. Everything is end-to-end encrypted (AES-256-GCM) with a key derived from
the pairing code, so the servers only see scrambled data and nobody without the
code can read your PC's info or send it commands. Online/offline is instant:
the server announces it when the PC's connection drops.

How it stays running (installed on first run):
  * "PCRemote\\Service" task - runs as SYSTEM at boot, before anyone signs in.
    It answers status and can shut down / restart at the sign-in screen, and it
    restarts the user agent below if it ever stops.
  * "PCRemote\\Agent" task  - runs in your session when you sign in; does
    everything (apps, volume, typing, screenshots...).
  * Both tasks are re-checked every 5 minutes, so a crash or a closed process
    comes back on its own.
  If you decline the Windows admin prompt, it falls back to starting when you sign in.

Command line:
  PCRemote.exe              install (first time) / show your code
  PCRemote.exe --reset      make a new code (old phones stop working)
  PCRemote.exe --uninstall  remove everything (also in Settings > Apps)
  PCRemote.exe --show-lock-clock   bring back the lock-screen clock/picture (Windows+L)
  PCRemote.exe --skip-lock-clock   skip it again (default: Windows+L goes straight to
                                   the PIN box, so unlocking from the phone always works)
"""

import base64
import ctypes
import difflib
import hashlib
import io
import json
import os
import platform
import re
import secrets
import shutil
import socket
import subprocess
import sys
import tempfile
import threading
import time
import urllib.parse
from collections import deque
from datetime import datetime

import psutil
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

VERSION = "4.3"
APP_NAME = "PC Remote"
IS_WINDOWS = sys.platform == "win32"
FROZEN = getattr(sys, "frozen", False)

PROGRAM_DATA = os.environ.get("PROGRAMDATA") or os.path.expanduser("~")
DATA_DIR = os.path.join(PROGRAM_DATA, "PCRemote")          # shared by SYSTEM + user
CONFIG_PATH = os.path.join(DATA_DIR, "config.json")
USER_DIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "PCRemote")
ADMIN_INSTALL_DIR = os.path.join(os.environ.get("PROGRAMFILES", r"C:\Program Files"), "PCRemote")
USER_INSTALL_DIR = os.path.join(USER_DIR, "app")
EXE_NAME = "PCRemote.exe"

# Public MQTT servers (TLS). The PC connects to all of them, the phone to the first that works.
BROKERS = [("broker.emqx.io", 8883, True), ("broker.hivemq.com", 8883, True)]
if os.environ.get("PCREMOTE_BROKERS"):  # testing: "host:port:tls,host:port:tls"
    BROKERS = [(h, int(p), t == "1") for h, p, t in
               (b.split(":") for b in os.environ["PCREMOTE_BROKERS"].split(","))]
AGENT_PORT = 47864            # held by the user agent (also "is the agent alive?")
SERVICE_PORT = 47865          # held by the SYSTEM service (also takes local requests)
SHUTDOWN_DELAY = 30           # seconds, so you can still cancel
STATUS_EVERY = 60             # live stats for the app (kept by the server as "last seen")
PRESENCE_EVERY = 20           # re-say "online", in case a late "offline" will overwrote it
MAX_CLOCK_SKEW = 600          # phone vs PC clock tolerance (anti-replay)
CODE_ALPHABET = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
TASK_FOLDER = "PCRemote"

MODE = "agent"                # or "service"


# --------------------------------------------------------------------------- #
# Small helpers
# --------------------------------------------------------------------------- #
def log(msg):
    line = f"{datetime.now():%Y-%m-%d %H:%M:%S} [{MODE}] {msg}"
    folder = DATA_DIR if MODE in ("service", "helper", "lockinput") else USER_DIR
    path = os.path.join(folder, f"pcremote-{MODE}.log")
    try:
        os.makedirs(folder, exist_ok=True)
        with open(path, "a", encoding="utf-8") as f:
            f.write(line + "\n")
        if os.path.getsize(path) > 1_000_000:
            os.replace(path, path + ".old")
    except OSError:
        pass
    if sys.stdout:
        try:
            print(line, flush=True)
        except Exception:
            pass


def load_config():
    try:
        with open(CONFIG_PATH, "r", encoding="utf-8") as f:
            return json.load(f)
    except (OSError, ValueError):
        return {}


def save_config(cfg):
    os.makedirs(DATA_DIR, exist_ok=True)
    with open(CONFIG_PATH, "w", encoding="utf-8") as f:
        json.dump(cfg, f, indent=2)


def message_box(text, title=APP_NAME, flags=0x40):
    """flags: 0x40 info, 0x30 warning, 0x4 yes/no. Returns 6 for Yes."""
    if IS_WINDOWS:
        return ctypes.windll.user32.MessageBoxW(0, text, title, flags | 0x40000)  # topmost
    print(f"[{title}] {text}")
    return 6


def run_hidden(args, timeout=60):
    kwargs = {"creationflags": 0x08000000} if IS_WINDOWS else {}  # CREATE_NO_WINDOW
    try:
        return subprocess.run(args, capture_output=True, text=True, timeout=timeout, **kwargs)
    except Exception as e:
        log(f"run {args[0]} failed: {e}")
        return subprocess.CompletedProcess(args, 1, "", str(e))


def port_in_use(port):
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.settimeout(1)
        return s.connect_ex(("127.0.0.1", port)) == 0


def hold_port(port, handler=None):
    """Single-instance lock that other processes can also probe with port_in_use().
    handler(bytes, conn) -> bytes answers small local requests (service only); returning
    None means the handler kept the connection open for itself."""
    for _ in range(60):
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        if not IS_WINDOWS:  # POSIX: ignore leftover TIME_WAIT (still one listener max)
            s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        try:
            s.bind(("127.0.0.1", port))
            s.listen(5)
            break
        except OSError:
            s.close()
            if port_in_use(port):
                return None  # another copy really is running
            time.sleep(5)  # port still being released after a crash: try again
    else:
        return None

    def accept_forever():
        while True:
            try:
                conn, _ = s.accept()
            except OSError:
                return
            keep = False
            try:
                if handler:
                    conn.settimeout(2)
                    data = conn.recv(256)
                    if data:
                        answer = handler(data, conn)
                        if answer is None:
                            keep = True
                        else:
                            conn.sendall(answer)
            except Exception:
                pass
            finally:
                if not keep:
                    conn.close()

    threading.Thread(target=accept_forever, daemon=True).start()
    return s


# --------------------------------------------------------------------------- #
# Pairing code, topics and encryption  (must match Crypto.java in the app)
# --------------------------------------------------------------------------- #
def new_code():
    raw = "".join(secrets.choice(CODE_ALPHABET) for _ in range(12))
    return f"{raw[0:4]}-{raw[4:8]}-{raw[8:12]}"


def raw_code(code):
    return code.replace("-", "").upper()


def topics(code):
    """Base MQTT topic. Sub-topics: c = commands, r = replies, s = latest status (kept),
    pa / ps = agent / service presence (kept; set to offline by the server if we vanish)."""
    h = hashlib.sha256(("pcremote-topic:" + raw_code(code)).encode()).hexdigest()[:24]
    return "pcremote/" + h


def key_for(code):
    return hashlib.sha256(("pcremote-key:" + raw_code(code)).encode()).digest()


AAD = b"pcremote-v2"


def encrypt(key, obj):
    nonce = secrets.token_bytes(12)
    return nonce + AESGCM(key).encrypt(nonce, json.dumps(obj).encode(), AAD)


def decrypt(key, blob):
    return json.loads(AESGCM(key).decrypt(blob[:12], blob[12:], AAD).decode())


# --------------------------------------------------------------------------- #
# MQTT connection
# --------------------------------------------------------------------------- #
class Link:
    """One always-on encrypted connection to one MQTT server (reconnects by itself)."""

    def __init__(self, host, port, tls, base, key, on_payload):
        import paho.mqtt.client as mqtt

        self.host, self.base, self.key = host, base, key
        self.presence = f"{base}/{'pa' if MODE == 'agent' else 'ps'}"
        self.connected = False
        c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                        client_id=f"pcr-{MODE[0]}-{secrets.token_hex(6)}", clean_session=True)
        c.will_set(self.presence, encrypt(key, {"type": "offline", "mode": MODE}), qos=1, retain=True)
        if tls:
            c.tls_set()  # Windows' trusted certificates
        c.reconnect_delay_set(2, 60)

        def on_connect(client, userdata, flags, reason, props=None):
            if reason.is_failure:
                log(f"{host}: refused ({reason})")
                return
            self.connected = True
            log(f"{host}: connected")
            client.subscribe(f"{base}/c", qos=0)
            self.announce()
            # The server may only now notice our previous (dead) connection and publish its
            # "offline" will over this "online": say it again a bit later.
            threading.Timer(6, self.announce).start()

        def on_disconnect(client, userdata, flags, reason, props=None):
            if self.connected:
                log(f"{host}: disconnected ({reason})")
            self.connected = False

        c.on_connect = on_connect
        c.on_disconnect = on_disconnect
        c.on_message = lambda client, userdata, msg: on_payload(msg.payload)
        c.connect_async(host, port, keepalive=30)
        c.loop_start()
        self.client = c

    def publish(self, sub, obj, retain=False):
        if self.connected:
            self.client.publish(f"{self.base}/{sub}", encrypt(self.key, obj),
                                qos=1 if retain else 0, retain=retain)

    def announce(self):
        """(Re)publishes 'online' (kept by the server). Done every 20 s, so a late 'offline'
        from an old dropped connection can't leave the app showing offline."""
        if self.connected:
            self.client.publish(self.presence, encrypt(self.key, {"type": "online", "mode": MODE,
                                                                  "time": int(time.time())}),
                                qos=1, retain=True)

    def say_offline(self):
        """Clean exit (shutdown/sleep): mark offline right away instead of waiting."""
        self.publish(self.presence.rsplit("/", 1)[1], {"type": "offline", "mode": MODE}, retain=True)


# --------------------------------------------------------------------------- #
# Status
# --------------------------------------------------------------------------- #
def idle_seconds():
    if not IS_WINDOWS or MODE == "service":
        return None

    class LASTINPUTINFO(ctypes.Structure):
        _fields_ = [("cbSize", ctypes.c_uint), ("dwTime", ctypes.c_uint)]

    lii = LASTINPUTINFO()
    lii.cbSize = ctypes.sizeof(lii)
    if ctypes.windll.user32.GetLastInputInfo(ctypes.byref(lii)):
        return int((ctypes.windll.kernel32.GetTickCount() - lii.dwTime) / 1000)
    return None


_wol_cache = [0.0, None]


def wol_info():
    """What the phone needs to wake this PC with Wake-on-LAN when it's off: the MAC of the
    network adapter that reaches the internet (Ethernet preferred) and that network's
    broadcast address. Refreshed every 10 minutes."""
    if time.time() - _wol_cache[0] < 600:
        return _wol_cache[1]
    info = None
    try:
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sk:
            sk.connect(("8.8.8.8", 80))  # no traffic is sent; just picks the outgoing adapter
            my_ip = sk.getsockname()[0]
        for name, addrs in psutil.net_if_addrs().items():
            ipv4 = [a for a in addrs if a.family == socket.AF_INET and a.address == my_ip]
            macs = [a.address for a in addrs if a.family == psutil.AF_LINK]
            if ipv4 and macs:
                import ipaddress
                net = ipaddress.IPv4Network(f"{my_ip}/{ipv4[0].netmask or '255.255.255.0'}", strict=False)
                info = {"mac": macs[0].replace("-", ":").upper(), "ip": my_ip,
                        "broadcast": str(net.broadcast_address), "adapter": name}
                break
    except Exception as e:
        log(f"wake-on-LAN info: {e}")
    _wol_cache[:] = [time.time(), info]
    return info


def status(kind="status", note="", **extra):
    vm = psutil.virtual_memory()
    drive = os.environ.get("SystemDrive", "C:") + "\\" if IS_WINDOWS else "/"
    disk = psutil.disk_usage(drive)
    try:
        bat = psutil.sensors_battery()
    except Exception:
        bat = None
    users = sorted({u.name for u in psutil.users()})
    s = {
        "type": kind,          # online | heartbeat | status | off | screenshot | apps
        "note": note,
        "host": socket.gethostname(),
        "time": int(time.time()),
        "mode": MODE,          # service = nobody signed in (or agent not running)
        "version": VERSION,
        "uptime": int(time.time() - psutil.boot_time()),
        "cpu": round(psutil.cpu_percent(interval=0.5)),
        "ram": round(vm.percent),
        "ram_total_gb": round(vm.total / 2**30, 1),
        "disk": round(disk.percent),
        "disk_free_gb": round(disk.free / 2**30),
        "battery": round(bat.percent) if bat else None,
        "charging": bool(bat.power_plugged) if bat else None,
        "idle": idle_seconds(),
        "user": ", ".join(users) if users else "",
        "locked": is_locked(),
        "wol": wol_info(),
        "os": f"{platform.system()} {platform.release()}",
    }
    s.update(extra)
    return s


# --------------------------------------------------------------------------- #
# Lock screen: detect it, and fingerprint unlock from the phone
# --------------------------------------------------------------------------- #
def input_desktop_name():
    """'Default' = normal desktop, 'Winlogon' = lock / sign-in screen, None = can't see it."""
    if not IS_WINDOWS:
        return "Default"
    u = ctypes.WinDLL("user32", use_last_error=True)
    u.OpenInputDesktop.restype = ctypes.c_void_p
    u.GetUserObjectInformationW.argtypes = [ctypes.c_void_p, ctypes.c_int, ctypes.c_void_p,
                                            ctypes.c_ulong, ctypes.POINTER(ctypes.c_ulong)]
    u.CloseDesktop.argtypes = [ctypes.c_void_p]
    h = u.OpenInputDesktop(0, False, 0x0001)  # DESKTOP_READOBJECTS
    if not h:
        return None
    try:
        buf = ctypes.create_unicode_buffer(256)
        n = ctypes.c_ulong()
        if u.GetUserObjectInformationW(h, 2, buf, ctypes.sizeof(buf), ctypes.byref(n)):  # UOI_NAME
            return buf.value
        return None
    finally:
        u.CloseDesktop(h)


def is_locked():
    """True while the lock screen (or sign-in screen) is showing."""
    if MODE == "service":
        return True  # the service only speaks when nobody is signed in
    name = input_desktop_name()
    return name is None or name.lower() != "default"


UNLOCK_TICKETS = {}  # service: one-time ticket -> (secret, created)


def fetch_secret(ticket):
    """Helper side: trade the one-time ticket for the PIN/password (local connection only)."""
    with socket.create_connection(("127.0.0.1", SERVICE_PORT), timeout=5) as c:
        c.sendall(f"secret {ticket}".encode())
        data = b""
        while True:
            chunk = c.recv(4096)
            if not chunk:
                break
            data += chunk
    return data.decode("utf-8")


def type_secret(secret):
    """Types using real keys for the current layout (most reliable in PIN/password boxes)."""
    if not IS_WINDOWS:
        log(f"(simulated) type {len(secret)} secret characters")
        return
    u = ctypes.windll.user32
    for ch in secret:
        r = u.VkKeyScanW(ord(ch))
        if r == -1 or (r >> 8) & 0x6:  # needs Ctrl/Alt (AltGr) or no key: send as unicode
            type_text(ch)
        else:
            press_char(ch)
        time.sleep(0.02)


# Runs (in PowerShell, as SYSTEM, on the lock screen) to make sure the PIN box is showing:
# if Windows opened on fingerprint/face/password, it clicks "Sign-in options" and then "PIN".
# Uses Windows UI Automation (what screen readers use), so it finds buttons by name, not position.
SELECT_PIN_PS = r"""
$ErrorActionPreference = 'SilentlyContinue'
Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes
Add-Type -Namespace PcRemote -Name Mouse -MemberDefinition '
[DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
[DllImport("user32.dll")] public static extern void mouse_event(int f, int x, int y, int d, int e);
[DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte scan, int flags, int extra);
[DllImport("user32.dll")] public static extern int GetSystemMetrics(int i);'
$AE = [System.Windows.Automation.AutomationElement]
$CT = [System.Windows.Automation.ControlType]
$Scope = [System.Windows.Automation.TreeScope]::Descendants
$Any = [System.Windows.Automation.Condition]::TrueCondition

# "Sign-in options" in common Windows languages (incl. Croatian, Serbian, Bosnian, Slovenian)
$OptionNames = 'sign-in options|sign in options|mogućnosti prijave|mogucnosti prijave|opcije prijave|' +
  'opcije prijavljivanja|opcije za prijavu|možnosti vpisa|možnosti prijave|anmeldeoptionen|' +
  'options de connexion|opciones de inicio de sesión|opzioni di accesso|opções de entrada|' +
  'opções de início de sessão|opcje logowania|aanmeldingsopties|přihlašovací možnosti|' +
  'možnosti prihlásenia|bejelentkezési beállítások|opțiuni de conectare|параметры входа|' +
  'параметри входу|опције пријављивања|inloggningsalternativ|log ind-indstillinger|påloggingsalternativer'
# Never touch "I forgot my PIN/password" links
$Forgot = 'forgot|forget|zaboravi|zaboravljen|pozab|vergessen|oubli|olvid|dimentic|esqueci|zapomn|vergeten|забыл|забули|reset'

function All { $AE::RootElement.FindAll($Scope, $Any) }
function Dump { foreach ($e in (All)) { $c = $e.Current
  if ($c.Name -or $c.AutomationId) { "UI {0} | {1} | id={2} | class={3}" -f $c.ControlType.ProgrammaticName, $c.Name, $c.AutomationId, $c.ClassName } } }
function Activate($e) {
  $p = $null
  if ($e.TryGetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern, [ref]$p)) { $p.Invoke(); return 'invoke' }
  if ($e.TryGetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern, [ref]$p)) { $p.Select(); return 'select' }
  if ($e.TryGetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern, [ref]$p)) { $p.Toggle(); return 'toggle' }
  $r = $e.Current.BoundingRectangle
  if (-not $r.IsEmpty) {
    [PcRemote.Mouse]::SetCursorPos([int]($r.X + $r.Width / 2), [int]($r.Y + $r.Height / 2)) | Out-Null
    [PcRemote.Mouse]::mouse_event(2, 0, 0, 0, 0); [PcRemote.Mouse]::mouse_event(4, 0, 0, 0, 0)
    return 'click'
  }
  return 'none'
}
function PinBox {
  foreach ($e in (All)) { $c = $e.Current
    if ($c.ControlType -eq $CT::Edit -and -not $c.IsOffscreen -and
        ($c.Name -cmatch '\bPIN\b' -or $c.AutomationId -match 'pin')) { return $e } }
  return $null
}
function OptionsLink {
  $all = All
  foreach ($e in $all) { $c = $e.Current     # by its visible name first
    if ($c.IsOffscreen -or $c.ControlType -eq $CT::Edit -or $c.Name -match $Forgot) { continue }
    if ($c.Name -match $OptionNames) { return $e } }
  foreach ($e in $all) { $c = $e.Current     # then by its internal id
    if ($c.IsOffscreen -or $c.ControlType -eq $CT::Edit -or $c.Name -match $Forgot) { continue }
    if ($c.AutomationId -match 'option' -and $c.AutomationId -notmatch 'access|ease|network|power|lang|keyboard') { return $e } }
  return $null
}
function PinChoice {
  foreach ($e in (All)) { $c = $e.Current
    if ($c.IsOffscreen -or $c.ControlType -eq $CT::Edit -or $c.ControlType -eq $CT::Text) { continue }
    if ($c.Name -match $Forgot) { continue }
    if ($c.Name -cmatch '\bPIN\b' -or $c.AutomationId -cmatch 'Pin|PIN') { return $e } }
  return $null
}

function PasswordBox {
  foreach ($e in (All)) { $c = $e.Current
    if ($c.ControlType -eq $CT::Edit -and $c.IsPassword -and -not $c.IsOffscreen) { return $e } }
  return $null
}
function SignInVisible { return ((PinBox) -or (OptionsLink) -or (PasswordBox)) }
function Space {
  [PcRemote.Mouse]::keybd_event(0x20, 0x39, 0, 0); Start-Sleep -Milliseconds 100
  [PcRemote.Mouse]::keybd_event(0x20, 0x39, 2, 0)
}
# The lock-screen picture is a window of Windows' LockApp; it goes away when lifted.
function PictureShowing {
  $ids = @(Get-Process -Name LockApp -ErrorAction SilentlyContinue | ForEach-Object { $_.Id })
  if ($ids.Count -eq 0) { return $false }
  foreach ($e in $AE::RootElement.FindAll([System.Windows.Automation.TreeScope]::Children, $Any)) {
    $c = $e.Current
    if ($ids -contains $c.ProcessId -and -not $c.IsOffscreen -and $c.BoundingRectangle.Width -gt 200) { return $true } }
  return $false
}

function Lifted {
  for ($i = 0; $i -lt 8; $i++) {
    if (-not (PictureShowing) -and (SignInVisible)) { return $true }
    Start-Sleep -Milliseconds 500
  }
  return $false
}
# 1. The helper already lifted the lock-screen clock. Wait for the sign-in controls; if they
#    can't be seen, go on anyway (the PIN box may still be there).
if (Lifted) { 'STEP sign-in screen is showing' } else { 'STEP sign-in controls not seen yet - going on' }

# 2. Make sure the PIN box is the one showing
for ($i = 0; $i -lt 12; $i++) {
  $box = PinBox
  if ($box) { $box.SetFocus(); 'STATE pin-ready'; exit 0 }
  $link = OptionsLink
  if ($link) { break }
  Start-Sleep -Milliseconds 500
}
if (-not $link) { 'STATE no-sign-in-options'; Dump; exit 2 }
'STEP sign-in options: ' + (Activate $link)
Start-Sleep -Milliseconds 1200
for ($i = 0; $i -lt 8; $i++) {
  $pin = PinChoice
  if ($pin) { 'STEP PIN: ' + (Activate $pin); break }
  Start-Sleep -Milliseconds 500
}
if (-not $pin) { 'STATE no-pin-choice'; Dump; exit 3 }
for ($i = 0; $i -lt 8; $i++) {
  Start-Sleep -Milliseconds 500
  $box = PinBox
  if ($box) { $box.SetFocus(); 'STATE pin-ready'; exit 0 }
}
'STATE pin-box-not-found'; Dump; exit 4
"""


def screen_windows():
    """Helper side: the big visible windows on the lock screen right now, as
    [(program name, width, height)] - top-most first."""
    from ctypes import wintypes as W
    u = ctypes.WinDLL("user32", use_last_error=True)
    dwm = ctypes.WinDLL("dwmapi")
    u.GetWindowThreadProcessId.argtypes = [W.HWND, ctypes.POINTER(W.DWORD)]
    u.IsWindowVisible.argtypes = [W.HWND]
    u.GetWindowRect.argtypes = [W.HWND, ctypes.POINTER(W.RECT)]
    dwm.DwmGetWindowAttribute.argtypes = [W.HWND, W.DWORD, ctypes.c_void_p, W.DWORD]
    names = {}
    found = []

    @ctypes.WINFUNCTYPE(W.BOOL, W.HWND, W.LPARAM)
    def cb(hwnd, _):
        try:
            if not u.IsWindowVisible(hwnd):
                return True
            r = W.RECT()
            u.GetWindowRect(hwnd, ctypes.byref(r))
            w, h = r.right - r.left, r.bottom - r.top
            cloaked = W.DWORD()
            dwm.DwmGetWindowAttribute(hwnd, 14, ctypes.byref(cloaked), 4)  # DWMWA_CLOAKED
            if w > 200 and h > 200 and not cloaked.value:
                pid = W.DWORD()
                u.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
                if pid.value not in names:
                    try:
                        names[pid.value] = psutil.Process(pid.value).name()
                    except psutil.Error:
                        names[pid.value] = f"pid {pid.value}"
                found.append((names[pid.value], w, h))
        except Exception:
            pass
        return True

    u.EnumWindows(cb, 0)  # windows on this thread's desktop (the lock screen)
    return found


def lock_clock_showing():
    """Helper side: is the lock-screen clock (Windows' LockApp) showing? Returns
    (True/False, details for the log)."""
    wins = screen_windows()
    shown = ", ".join(f"{n} {w}x{h}" for n, w, h in wins[:6]) or "no windows found"
    clock = any(n.lower() == "lockapp.exe" for n, _, _ in wins)
    return clock, shown


def mouse_at(fx, fy, flags=0):
    """Mouse event at a spot on the main screen (fx, fy = 0..1 of its width/height)."""
    ctypes.windll.user32.mouse_event(0x8000 | 0x0001 | flags, int(fx * 65535), int(fy * 65535), 0, 0)


def swipe_up(x=0.3):
    """Drags upward with the left button held, like swiping the lock-screen clock away
    with a finger. Starts near the bottom, left of the middle (away from the weather
    widget and the picture's info spots)."""
    mouse_at(x, 0.9)
    time.sleep(0.1)
    mouse_at(x, 0.9, 0x0002)
    time.sleep(0.05)
    for i in range(1, 25):
        mouse_at(x, 0.9 - 0.75 * i / 24)
        time.sleep(0.015)
    mouse_at(x, 0.15, 0x0004)


_touch_ready = [False]


def touch_swipe_up(fx=0.3):
    """Injects a one-finger swipe up the screen (touch input, like on a touchscreen; works
    on PCs without one too). Returns a short result for the log."""
    from ctypes import wintypes as W

    class POINTER_INFO(ctypes.Structure):
        _fields_ = [("pointerType", W.DWORD), ("pointerId", ctypes.c_uint32),
                    ("frameId", ctypes.c_uint32), ("pointerFlags", ctypes.c_uint32),
                    ("sourceDevice", W.HANDLE), ("hwndTarget", W.HWND),
                    ("ptPixelLocation", W.POINT), ("ptHimetricLocation", W.POINT),
                    ("ptPixelLocationRaw", W.POINT), ("ptHimetricLocationRaw", W.POINT),
                    ("dwTime", W.DWORD), ("historyCount", ctypes.c_uint32),
                    ("InputData", ctypes.c_int32), ("dwKeyStates", W.DWORD),
                    ("PerformanceCount", ctypes.c_uint64), ("ButtonChangeType", ctypes.c_int)]

    class POINTER_TOUCH_INFO(ctypes.Structure):
        _fields_ = [("pointerInfo", POINTER_INFO), ("touchFlags", ctypes.c_uint32),
                    ("touchMask", ctypes.c_uint32), ("rcContact", W.RECT),
                    ("rcContactRaw", W.RECT), ("orientation", ctypes.c_uint32),
                    ("pressure", ctypes.c_uint32)]

    u = ctypes.WinDLL("user32", use_last_error=True)
    try:
        u.SetProcessDPIAware()  # touch uses real screen pixels
    except Exception:
        pass
    if not _touch_ready[0]:
        if not u.InitializeTouchInjection(1, 1):  # 1 finger, show touch feedback
            return f"touch not available (error {ctypes.get_last_error()})"
        _touch_ready[0] = True
    w, h = u.GetSystemMetrics(0), u.GetSystemMetrics(1)
    x = int(w * fx)

    def send(y, flags):
        t = POINTER_TOUCH_INFO()
        t.pointerInfo.pointerType = 2  # PT_TOUCH
        t.pointerInfo.pointerId = 0
        t.pointerInfo.pointerFlags = flags
        t.pointerInfo.ptPixelLocation = W.POINT(x, int(y))
        t.touchMask = 0x1 | 0x2 | 0x4  # contact area, orientation, pressure
        t.rcContact = W.RECT(x - 4, int(y) - 4, x + 4, int(y) + 4)
        t.orientation = 90
        t.pressure = 32000
        if not u.InjectTouchInput(1, ctypes.byref(t)):
            raise OSError(ctypes.get_last_error())

    DOWN, UPDATE, UP = 0x10000 | 0x2 | 0x4, 0x20000 | 0x2 | 0x4, 0x40000
    try:
        y0, y1, steps = h * 0.85, h * 0.15, 30
        send(y0, DOWN)
        time.sleep(0.03)
        for i in range(1, steps + 1):
            send(y0 + (y1 - y0) * i / steps, UPDATE)
            time.sleep(0.012)
        send(y1, UP)
        return "ok"
    except OSError as e:
        return f"blocked by Windows (error {e})"


def lift_lock_clock():
    """Helper side: gets rid of the lock-screen clock so the sign-in box shows: a finger
    swipe up, a mouse drag up, and if the clock app (LockApp) is still showing, closes it
    - Windows then shows the sign-in box straight away (and brings the clock back the
    next time the PC locks). Never gives up early just because it can't recognise the
    clock: the swipes are harmless on the sign-in screen."""
    showing, shown = lock_clock_showing()
    log(f"helper: CLOCK {'showing' if showing else 'not recognised'} - on screen: {shown}")

    def gone(step):
        time.sleep(1.2)
        now, shown_now = lock_clock_showing()
        log(f"helper: CLOCK after {step}: {'still showing' if now else 'not showing'} - on screen: {shown_now}")
        return showing and not now  # we saw it before and now it went away

    log(f"helper: CLOCK finger swipe up: {touch_swipe_up()}")
    if gone("finger swipe"):
        return
    swipe_up()
    log("helper: CLOCK mouse drag up: done")
    if gone("mouse drag"):
        return
    closed = False
    for p in psutil.process_iter(["name"]):
        if (p.info["name"] or "").lower() == "lockapp.exe":
            try:
                p.kill()
                closed = True
                log(f"helper: CLOCK closed LockApp (pid {p.pid})")
            except psutil.Error as e:
                log(f"helper: CLOCK couldn't close LockApp: {e}")
    if closed:
        gone("closing LockApp")
    else:
        log("helper: CLOCK LockApp isn't running - nothing to close")


def select_pin_option():
    """Makes the lock screen show the PIN box. Returns True if it's ready for typing."""
    if not IS_WINDOWS:
        log("(simulated) select PIN sign-in option")
        return True
    script = base64.b64encode(SELECT_PIN_PS.encode("utf-16-le")).decode()
    r = run_hidden(["powershell", "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass",
                    "-EncodedCommand", script], timeout=50)
    for line in (r.stdout or "").splitlines()[:200]:
        if line.strip():
            log("helper: " + line.strip()[:200])
    if r.stderr and r.stderr.strip():
        log("helper: powershell said: " + r.stderr.strip()[:300])
    return r.returncode == 0


def logon_typer(ticket):
    """Runs as SYSTEM on the sign-in/lock screen desktop (started by the service).
    Exit codes: 0 unlocked, 3 still locked (wrong PIN/password?), 4 wasn't locked,
    5 error, 6 couldn't get the PIN/password, 7 couldn't reach the lock screen."""
    global MODE
    MODE = "helper"
    try:
        log("helper: started")
        try:
            secret = fetch_secret(ticket)
        except Exception as e:
            log(f"helper: couldn't get the secret: {e}")
            return 6
        if not secret:
            log("helper: no secret (ticket expired or used)")
            return 6
        u = ctypes.WinDLL("user32", use_last_error=True)
        u.OpenInputDesktop.restype = ctypes.c_void_p
        u.SetThreadDesktop.argtypes = [ctypes.c_void_p]
        h = u.OpenInputDesktop(0, False, 0x10000000)  # GENERIC_ALL
        if not h or not u.SetThreadDesktop(h):
            log(f"helper: couldn't attach to the input desktop (error {ctypes.get_last_error()})")
            return 7
        # Safety: only ever type on the lock / sign-in screen, never into a normal desktop.
        name = input_desktop_name()
        log(f"helper: input desktop is {name!r}")
        if name is None:
            return 7
        if name.lower() == "default":
            return 4
        # Wake the display and keep it on while we work
        ctypes.windll.kernel32.SetThreadExecutionState(0x80000000 | 0x00000002 | 0x00000001)
        mouse("move", 40, 40)
        mouse("move", -40, -40)
        time.sleep(2.0)              # let the monitor wake up and the clock screen show
        if load_config().get("show_lock_clock") or lock_clock_showing()[0]:
            lift_lock_clock()
        else:
            log("helper: CLOCK skipped by Windows (lock-screen clock is turned off) - straight to the PIN")
        # Then make sure the PIN box is showing (Sign-in options -> PIN) and has the cursor.
        if not select_pin_option():
            log("helper: automatic steps didn't finish - typing anyway")
        press("ctrl", "a")           # clear the box
        press("backspace")
        type_secret(secret)
        press("enter")
        log("helper: entered PIN/password, waiting for Windows")
        for _ in range(30):          # up to 15 s for Windows to sign in
            time.sleep(0.5)
            n = input_desktop_name()
            if n and n.lower() == "default":
                log("helper: unlocked")
                return 0
        log("helper: still locked")
        return 3
    except Exception as e:
        log(f"helper: error {e}")
        return 5


def enable_privileges(*names):
    """Turns on privileges this SYSTEM process holds but has switched off by default."""
    from ctypes import wintypes as W

    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    adv = ctypes.WinDLL("advapi32", use_last_error=True)
    k32.GetCurrentProcess.restype = W.HANDLE
    adv.OpenProcessToken.argtypes = [W.HANDLE, W.DWORD, ctypes.POINTER(W.HANDLE)]
    adv.LookupPrivilegeValueW.argtypes = [W.LPCWSTR, W.LPCWSTR, ctypes.c_void_p]
    adv.AdjustTokenPrivileges.argtypes = [W.HANDLE, W.BOOL, ctypes.c_void_p, W.DWORD, ctypes.c_void_p, ctypes.c_void_p]
    k32.CloseHandle.argtypes = [W.HANDLE]

    class LUID(ctypes.Structure):
        _fields_ = [("LowPart", W.DWORD), ("HighPart", W.LONG)]

    class TOKEN_PRIVILEGES(ctypes.Structure):
        _fields_ = [("PrivilegeCount", W.DWORD), ("Luid", LUID), ("Attributes", W.DWORD)]

    tok = W.HANDLE()
    if not adv.OpenProcessToken(k32.GetCurrentProcess(), 0x0020 | 0x0008, ctypes.byref(tok)):
        return
    try:
        for name in names:
            tp = TOKEN_PRIVILEGES(1, LUID(), 0x2)  # SE_PRIVILEGE_ENABLED
            if adv.LookupPrivilegeValueW(None, name, ctypes.byref(tp.Luid)):
                adv.AdjustTokenPrivileges(tok, False, ctypes.byref(tp), 0, None, None)
                err = ctypes.get_last_error()
                if err:
                    log(f"unlock: privilege {name} not available (error {err})")
    finally:
        k32.CloseHandle(tok)


def console_session():
    """The session shown on the PC's screen, or None if no screen is attached."""
    if not IS_WINDOWS:
        return 1
    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    k32.WTSGetActiveConsoleSessionId.restype = ctypes.c_ulong
    session = k32.WTSGetActiveConsoleSessionId()
    return None if session == 0xFFFFFFFF else session


def start_on_logon_screen(extra_args):
    """Service side: starts this program as SYSTEM in the console session, on the
    sign-in/lock screen desktop (the only place that can press keys and click there).
    Returns (process handle, thread handle, pid, session); the caller closes the handles."""
    from ctypes import wintypes as W

    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    adv = ctypes.WinDLL("advapi32", use_last_error=True)
    k32.GetCurrentProcess.restype = W.HANDLE
    adv.OpenProcessToken.argtypes = [W.HANDLE, W.DWORD, ctypes.POINTER(W.HANDLE)]
    adv.DuplicateTokenEx.argtypes = [W.HANDLE, W.DWORD, ctypes.c_void_p, ctypes.c_int, ctypes.c_int,
                                     ctypes.POINTER(W.HANDLE)]
    adv.SetTokenInformation.argtypes = [W.HANDLE, ctypes.c_int, ctypes.c_void_p, W.DWORD]
    k32.CloseHandle.argtypes = [W.HANDLE]

    class STARTUPINFO(ctypes.Structure):
        _fields_ = [("cb", W.DWORD), ("lpReserved", W.LPWSTR), ("lpDesktop", W.LPWSTR),
                    ("lpTitle", W.LPWSTR), ("dwX", W.DWORD), ("dwY", W.DWORD), ("dwXSize", W.DWORD),
                    ("dwYSize", W.DWORD), ("dwXCountChars", W.DWORD), ("dwYCountChars", W.DWORD),
                    ("dwFillAttribute", W.DWORD), ("dwFlags", W.DWORD), ("wShowWindow", W.WORD),
                    ("cbReserved2", W.WORD), ("lpReserved2", ctypes.c_void_p),
                    ("hStdInput", W.HANDLE), ("hStdOutput", W.HANDLE), ("hStdError", W.HANDLE)]

    class PROCESS_INFORMATION(ctypes.Structure):
        _fields_ = [("hProcess", W.HANDLE), ("hThread", W.HANDLE),
                    ("dwProcessId", W.DWORD), ("dwThreadId", W.DWORD)]

    adv.CreateProcessAsUserW.argtypes = [W.HANDLE, W.LPCWSTR, W.LPWSTR, ctypes.c_void_p, ctypes.c_void_p,
                                         W.BOOL, W.DWORD, ctypes.c_void_p, W.LPCWSTR,
                                         ctypes.POINTER(STARTUPINFO), ctypes.POINTER(PROCESS_INFORMATION)]

    enable_privileges("SeTcbPrivilege", "SeAssignPrimaryTokenPrivilege", "SeIncreaseQuotaPrivilege")
    session = console_session()
    if session is None:
        raise RuntimeError("No screen is attached to the PC right now")
    tok, dup = W.HANDLE(), W.HANDLE()
    if not adv.OpenProcessToken(k32.GetCurrentProcess(), 0x000F01FF, ctypes.byref(tok)):
        raise RuntimeError(f"Unlock needs the full setup (run PCRemote.exe and click Yes) "
                           f"[token error {ctypes.get_last_error()}]")
    try:
        if not adv.DuplicateTokenEx(tok, 0x02000000, None, 2, 1, ctypes.byref(dup)):
            raise RuntimeError(f"Couldn't prepare the sign-in screen helper [error {ctypes.get_last_error()}]")
        sid = W.DWORD(session)
        if not adv.SetTokenInformation(dup, 12, ctypes.byref(sid), 4):  # TokenSessionId
            raise RuntimeError(f"Unlock needs the full setup (run PCRemote.exe and click Yes) "
                               f"[session error {ctypes.get_last_error()}]")
        si = STARTUPINFO()
        si.cb = ctypes.sizeof(STARTUPINFO)
        si.lpDesktop = "winsta0\\winlogon"
        pi = PROCESS_INFORMATION()
        exe = [sys.executable] + ([] if FROZEN else [os.path.abspath(__file__)])
        cmdline = ctypes.create_unicode_buffer(subprocess.list2cmdline(exe + list(extra_args)))
        if not adv.CreateProcessAsUserW(dup, None, cmdline, None, None, False, 0x08000000,
                                        None, None, ctypes.byref(si), ctypes.byref(pi)):
            raise RuntimeError(f"Couldn't start the sign-in screen helper [error {ctypes.get_last_error()}]")
        return pi.hProcess, pi.hThread, pi.dwProcessId, session
    finally:
        k32.CloseHandle(tok)
        if dup:
            k32.CloseHandle(dup)


def unlock_with(secret):
    """Service side: starts logon_typer as SYSTEM on the active console's sign-in/lock
    screen. The helper collects the secret with a random one-time ticket over the local
    connection (it's never on a command line or on disk). Returns the helper's exit code."""
    if not IS_WINDOWS:
        log(f"(simulated) unlock with {len(secret)} characters")
        return 0
    from ctypes import wintypes as W

    k32 = ctypes.WinDLL("kernel32", use_last_error=True)
    k32.CloseHandle.argtypes = [W.HANDLE]
    k32.WaitForSingleObject.argtypes = [W.HANDLE, W.DWORD]
    k32.GetExitCodeProcess.argtypes = [W.HANDLE, ctypes.POINTER(W.DWORD)]

    helper_log = os.path.join(DATA_DIR, "pcremote-helper.log")
    try:
        start_at = os.path.getsize(helper_log)
    except OSError:
        start_at = 0
    LAST_UNLOCK_STEPS[:] = []
    ticket = secrets.token_hex(16)
    UNLOCK_TICKETS[ticket] = (secret, time.time())
    try:
        process, thread, pid, session = start_on_logon_screen(["--logon-typer", ticket])
        log(f"unlock: helper started in console session {session} (pid {pid})")
        k32.WaitForSingleObject(process, 90000)  # longer than all the steps together
        code = W.DWORD(5)
        k32.GetExitCodeProcess(process, ctypes.byref(code))
        log(f"unlock: helper finished with code {code.value}")
        try:  # what happened to the lock-screen clock, for the phone's pop-up
            with open(helper_log, "r", encoding="utf-8", errors="replace") as f:
                f.seek(start_at if os.path.getsize(helper_log) >= start_at else 0)
                LAST_UNLOCK_STEPS[:] = [ln.split("helper: CLOCK ", 1)[1].strip()[:160]
                                        for ln in f if "helper: CLOCK " in ln]
        except OSError:
            pass
        k32.CloseHandle(process)
        k32.CloseHandle(thread)
        return code.value
    finally:
        UNLOCK_TICKETS.pop(ticket, None)


LAST_UNLOCK_STEPS = []  # lock-screen clock steps of the last unlock (shown on the phone)

UNLOCK_RESULTS = {
    0: "Unlocked",
    3: "Entered it, but the PC is still locked. Is the PIN/password right? Update it in the app.",
    4: "It's already unlocked",
    5: "Couldn't unlock (helper error - see C:\\ProgramData\\PCRemote\\pcremote-helper.log)",
    6: "The PC couldn't receive the PIN/password in time. Try again.",
    7: "Couldn't reach the lock screen. Is the screen on and the PC locked?",
    259: "Still unlocking… check the PC",
}


# --------------------------------------------------------------------------- #
# Power
# --------------------------------------------------------------------------- #
def do_power(action):
    if not IS_WINDOWS:
        log(f"(simulated) {action}")
        return
    if action == "shutdown":
        run_hidden(["shutdown", "/s", "/f", "/t", str(SHUTDOWN_DELAY)])
    elif action == "restart":
        run_hidden(["shutdown", "/r", "/f", "/t", str(SHUTDOWN_DELAY)])
    elif action == "logoff":
        run_hidden(["shutdown", "/l", "/f"])
    elif action == "sleep":
        ctypes.windll.powrprof.SetSuspendState(0, 1, 0)
    elif action == "hibernate":
        ctypes.windll.powrprof.SetSuspendState(1, 1, 0)
    elif action == "lock":
        ctypes.windll.user32.LockWorkStation()


def do_cancel():
    return run_hidden(["shutdown", "/a"]).returncode == 0 if IS_WINDOWS else True


# --------------------------------------------------------------------------- #
# Keyboard, volume, media
# --------------------------------------------------------------------------- #
VK = {"volume_mute": 0xAD, "volume_down": 0xAE, "volume_up": 0xAF,
      "next": 0xB0, "previous": 0xB1, "playpause": 0xB3, "stop": 0xB2,
      "win": 0x5B, "d": 0x44, "enter": 0x0D, "escape": 0x1B, "tab": 0x09,
      "backspace": 0x08, "space": 0x20, "alt": 0x12, "f4": 0x73,
      "left": 0x25, "up": 0x26, "right": 0x27, "down": 0x28,
      "ctrl": 0x11, "shift": 0x10, "l": 0x4C, "delete": 0x2E, "home": 0x24, "end": 0x23,
      "pageup": 0x21, "pagedown": 0x22, "f5": 0x74, "f11": 0x7A, "a": 0x41, "c": 0x43,
      "v": 0x56, "z": 0x5A, "w": 0x57, "t": 0x54}


# Keys that live on the "extended" part of the keyboard (need a flag to be read correctly)
EXTENDED_VKS = {0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x2E, 0x5B}


def key_event(vk, up=False):
    """One key down/up with its real scan code. Some apps (like the Windows lock screen)
    ignore keys that come without one."""
    u = ctypes.windll.user32
    scan = u.MapVirtualKeyW(vk, 0) & 0xFF
    flags = (0x2 if up else 0) | (0x1 if vk in EXTENDED_VKS else 0)
    u.keybd_event(vk, scan, flags, 0)


def press(*keys, times=1):
    if not IS_WINDOWS:
        log(f"(simulated) press {'+'.join(keys)} x{times}")
        return
    for _ in range(times):
        for k in keys:
            key_event(VK[k])
        time.sleep(0.02)
        for k in reversed(keys):
            key_event(VK[k], up=True)
        time.sleep(0.01)


def press_char(ch):
    """Presses the real key for a character on the current keyboard layout."""
    if not IS_WINDOWS:
        log(f"(simulated) key {ch!r}")
        return
    u = ctypes.windll.user32
    r = u.VkKeyScanW(ord(ch))
    vk, shift = r & 0xFF, (r >> 8) & 1
    if shift:
        key_event(0x10)
    key_event(vk)
    key_event(vk, up=True)
    if shift:
        key_event(0x10, up=True)


MOUSE_FLAGS = {"left": (0x0002, 0x0004), "right": (0x0008, 0x0010), "middle": (0x0020, 0x0040)}


def mouse(action, x=0, y=0):
    """Mouse mode: move by (x, y) pixels, click, double-click, drag, scroll."""
    if not IS_WINDOWS:
        log(f"(simulated) mouse {action} {x} {y}")
        return
    ev = ctypes.windll.user32.mouse_event
    if action == "move":
        ev(0x0001, int(x), int(y), 0, 0)
    elif action in MOUSE_FLAGS:
        down, up = MOUSE_FLAGS[action]
        ev(down, 0, 0, 0, 0)
        ev(up, 0, 0, 0, 0)
    elif action == "double":
        for _ in range(2):
            ev(0x0002, 0, 0, 0, 0)
            ev(0x0004, 0, 0, 0, 0)
    elif action == "down":      # start dragging
        ev(0x0002, 0, 0, 0, 0)
    elif action == "up":        # stop dragging
        ev(0x0004, 0, 0, 0, 0)
    elif action == "scroll":    # y > 0 scrolls up
        ev(0x0800, 0, 0, int(y), 0)
    elif action == "hscroll":
        ev(0x1000, 0, 0, int(x), 0)


def set_volume(percent):
    percent = max(0, min(100, int(percent)))
    press("volume_down", times=50)          # each step is 2%
    press("volume_up", times=round(percent / 2))


def type_text(text):
    if not IS_WINDOWS:
        log(f"(simulated) type {len(text)} characters")
        return
    from ctypes import wintypes

    class KEYBDINPUT(ctypes.Structure):
        _fields_ = [("wVk", wintypes.WORD), ("wScan", wintypes.WORD),
                    ("dwFlags", wintypes.DWORD), ("time", wintypes.DWORD),
                    ("dwExtraInfo", ctypes.c_size_t)]

    class MOUSEINPUT(ctypes.Structure):
        _fields_ = [("dx", wintypes.LONG), ("dy", wintypes.LONG),
                    ("mouseData", wintypes.DWORD), ("dwFlags", wintypes.DWORD),
                    ("time", wintypes.DWORD), ("dwExtraInfo", ctypes.c_size_t)]

    class _U(ctypes.Union):
        _fields_ = [("ki", KEYBDINPUT), ("mi", MOUSEINPUT)]

    class INPUT(ctypes.Structure):
        _fields_ = [("type", wintypes.DWORD), ("u", _U)]

    send = ctypes.windll.user32.SendInput
    for ch in text:
        if ch == "\n":
            press("enter")
            continue
        units = ch.encode("utf-16-le")
        for i in range(0, len(units), 2):
            code = int.from_bytes(units[i:i + 2], "little")
            for flags in (0x0004, 0x0004 | 0x0002):  # KEYEVENTF_UNICODE (+ KEYUP)
                inp = INPUT(type=1, u=_U(ki=KEYBDINPUT(0, code, flags, 0, 0)))
                send(1, ctypes.byref(inp), ctypes.sizeof(INPUT))
        time.sleep(0.005)


def do_input(cmd, arg, data):
    """Mouse / keys / typing from the app (commands mouse, kbd, key, type)."""
    if cmd == "mouse":
        mouse(arg, data.get("x", 0), data.get("y", 0))
    elif cmd == "type":
        type_text(arg)
    elif cmd == "kbd" and arg == "text":
        type_text(str(data.get("text", "")))
    else:
        keys = [k for k in arg.lower().split("+") if k in VK]
        if keys:
            press(*keys)


def tap_key(vk, hold=0.1):
    """Presses and releases one key like a real keyboard (virtual key + scan code, held
    for a moment) and says whether Windows accepted it - for the lock screen."""
    if not IS_WINDOWS:
        log(f"(simulated) tap key {vk:#x}")
        return "ok"
    from ctypes import wintypes

    class KEYBDINPUT(ctypes.Structure):
        _fields_ = [("wVk", wintypes.WORD), ("wScan", wintypes.WORD),
                    ("dwFlags", wintypes.DWORD), ("time", wintypes.DWORD),
                    ("dwExtraInfo", ctypes.c_size_t)]

    class MOUSEINPUT(ctypes.Structure):  # only here so INPUT has the right size
        _fields_ = [("dx", wintypes.LONG), ("dy", wintypes.LONG),
                    ("mouseData", wintypes.DWORD), ("dwFlags", wintypes.DWORD),
                    ("time", wintypes.DWORD), ("dwExtraInfo", ctypes.c_size_t)]

    class _U(ctypes.Union):
        _fields_ = [("ki", KEYBDINPUT), ("mi", MOUSEINPUT)]

    class INPUT(ctypes.Structure):
        _fields_ = [("type", wintypes.DWORD), ("u", _U)]

    u = ctypes.WinDLL("user32", use_last_error=True)
    u.SendInput.argtypes = [wintypes.UINT, ctypes.c_void_p, ctypes.c_int]
    u.SendInput.restype = wintypes.UINT
    scan = u.MapVirtualKeyW(vk, 0) & 0xFF
    ext = 0x1 if vk in EXTENDED_VKS else 0
    results = []
    for up in (False, True):
        inp = INPUT(type=1, u=_U(ki=KEYBDINPUT(vk, scan, ext | (0x2 if up else 0), 0, 0)))
        n = u.SendInput(1, ctypes.byref(inp), ctypes.sizeof(INPUT))
        results.append("ok" if n == 1 else f"blocked by Windows (error {ctypes.get_last_error()})")
        if not up:
            time.sleep(hold)
    return results[0] if results[0] == results[1] else " / ".join(results)


# --------------------------------------------------------------------------- #
# Mouse and keys on the lock / sign-in screen
#
# Windows shows the lock screen on a separate, protected desktop ("Winlogon").
# Clicks and key presses sent by the normal agent (which lives on your regular
# desktop) are silently thrown away while it's showing - Windows only accepts
# input there from a SYSTEM program that sits on that desktop itself. So while
# the PC is locked (or nobody is signed in), the SYSTEM service keeps a small
# helper on the lock screen and passes it the app's mouse/keyboard commands.
# The helper only ever acts while the lock/sign-in screen is showing.
# --------------------------------------------------------------------------- #
LOCK_INPUT_CMDS = ("mouse", "kbd", "key", "type")
_console_lock_cache = [0.0, None]


def console_locked():
    """Service side: True if the PC's screen is locked, False if someone is using it
    unlocked, None if unknown (e.g. the sign-in screen with nobody signed in)."""
    if not IS_WINDOWS:
        return False
    if time.time() - _console_lock_cache[0] < 0.5:
        return _console_lock_cache[1]
    result = None
    session = console_session()
    if session is not None:
        wts = ctypes.WinDLL("wtsapi32", use_last_error=True)
        wts.WTSQuerySessionInformationW.argtypes = [ctypes.c_void_p, ctypes.c_ulong, ctypes.c_int,
                                                    ctypes.POINTER(ctypes.c_void_p),
                                                    ctypes.POINTER(ctypes.c_ulong)]
        wts.WTSFreeMemory.argtypes = [ctypes.c_void_p]
        buf, size = ctypes.c_void_p(), ctypes.c_ulong()
        if wts.WTSQuerySessionInformationW(None, session, 25, ctypes.byref(buf), ctypes.byref(size)):
            try:  # WTSINFOEXW: Level (DWORD), then WTSINFOEX_LEVEL1_W at offset 8
                if buf.value and size.value >= 20 and ctypes.c_ulong.from_address(buf.value).value == 1:
                    flags = ctypes.c_long.from_address(buf.value + 16).value
                    result = True if flags == 0 else False if flags == 1 else None
            finally:
                wts.WTSFreeMemory(buf)
    _console_lock_cache[:] = [time.time(), result]
    return result


class InputDesktop:
    """Lock-input helper: keeps this thread on whatever desktop currently gets the
    keyboard and mouse, so the presses land on the lock / sign-in screen."""

    def __init__(self):
        self.handle = None
        self.name = None
        self.checked = 0.0
        u = ctypes.WinDLL("user32", use_last_error=True)
        u.OpenInputDesktop.restype = ctypes.c_void_p
        u.SetThreadDesktop.argtypes = [ctypes.c_void_p]
        u.CloseDesktop.argtypes = [ctypes.c_void_p]
        u.GetUserObjectInformationW.argtypes = [ctypes.c_void_p, ctypes.c_int, ctypes.c_void_p,
                                                ctypes.c_ulong, ctypes.POINTER(ctypes.c_ulong)]
        self.u = u

    def current(self):
        """Name of the input desktop ('Winlogon' on the lock screen), after moving onto it."""
        if time.time() - self.checked < 0.3:
            return self.name
        self.checked = time.time()
        u = self.u
        h = u.OpenInputDesktop(0, False, 0x10000000)  # GENERIC_ALL
        if not h:
            self.name = None
            return None
        buf, n = ctypes.create_unicode_buffer(256), ctypes.c_ulong()
        name = buf.value if u.GetUserObjectInformationW(h, 2, buf, ctypes.sizeof(buf), ctypes.byref(n)) else None
        if name and name.lower() != "default" and name != self.name:
            if not u.SetThreadDesktop(h):
                log(f"couldn't move onto the {name} desktop (error {ctypes.get_last_error()})")
                u.CloseDesktop(h)
                self.name = None
                return None
            log(f"now on the {name} desktop")
            old, self.handle = self.handle, h
            if old:
                u.CloseDesktop(old)
        else:
            u.CloseDesktop(h)
        self.name = name
        return name


def lock_input_helper(ticket):
    """Runs as SYSTEM on the lock / sign-in screen (started by the service). Receives the
    app's mouse/keyboard commands from the service and does them there."""
    global MODE
    MODE = "lockinput"
    log("started")
    try:
        conn = socket.create_connection(("127.0.0.1", SERVICE_PORT), timeout=5)
        conn.sendall(f"inputhelper {ticket}".encode())
        conn.settimeout(None)
        stream = conn.makefile("rb")
        if stream.readline().strip() != b"ok":
            log("the service didn't accept this helper")
            return 6
    except OSError as e:
        log(f"couldn't reach the service: {e}")
        return 6
    desk = InputDesktop() if IS_WINDOWS else None
    warned = False
    for line in stream:
        try:
            data = json.loads(line)
            name = desk.current() if desk else "Winlogon"
            if not name or name.lower() == "default":
                if not warned:  # unlocked: the normal agent does it
                    log(f"input desktop is {name!r} - leaving it to the agent")
                    warned = True
                continue
            warned = False
            cmd, arg = str(data.get("cmd", "")), str(data.get("arg", ""))
            if (cmd in ("kbd", "key") and arg.lower() in ("space", "enter")) or \
                    (cmd == "mouse" and arg == "left"):
                # The lock-screen clock ignores simulated keys/clicks: swipe it away instead.
                showing, shown = lock_clock_showing()
                if showing:
                    log(f"clock showing ({shown}) - finger swipe up: {touch_swipe_up()}")
                    continue
            do_input(cmd, arg, data)
        except Exception as e:
            log(f"input error: {e}")
    log("service closed the connection - exiting")
    return 0


class LockScreenInput:
    """Service side: starts the lock-input helper and passes commands to it."""

    def __init__(self):
        self.lock = threading.Lock()
        self.conn = None
        self.session = None
        self.ticket = None
        self.started = 0.0
        self.pending = deque(maxlen=300)  # commands that arrive while it's starting

    def ensure(self):
        """Makes sure a helper is running (or starting) in the current console session."""
        if not IS_WINDOWS:
            return
        session = console_session()
        with self.lock:
            if self.conn and self.session != session:
                log("screen moved to another session - restarting the lock-screen helper")
                self._drop()
            if self.conn or session is None:
                return
            if self.ticket and time.time() - self.started < 20:
                return  # already starting
            self.ticket = ticket = secrets.token_hex(16)
            self.started = time.time()
            self.session = session
        try:
            process, thread, pid, _ = start_on_logon_screen(["--lock-input", ticket])
            k32 = ctypes.windll.kernel32
            k32.CloseHandle.argtypes = [ctypes.c_void_p]
            k32.CloseHandle(process)
            k32.CloseHandle(thread)
            log(f"lock-screen helper started in session {session} (pid {pid})")
        except Exception as e:
            log(f"couldn't start the lock-screen helper: {e}")

    def attach(self, ticket, conn):
        """Local request from a helper that just started. True if it's the one we started."""
        with self.lock:
            if not self.ticket or not secrets.compare_digest(ticket, self.ticket):
                return False
            self.ticket = None
            self._drop()
            conn.settimeout(5)
            try:
                conn.sendall(b"ok\n")
                for t, line in self.pending:
                    if time.time() - t < 10:
                        conn.sendall(line)
            except OSError:
                return False
            finally:
                self.pending.clear()
            self.conn = conn
        log("lock-screen helper connected")
        threading.Thread(target=self._watch, args=(conn,), daemon=True).start()
        return True

    def _watch(self, conn):
        while True:
            try:
                if not conn.recv(64):
                    break
            except socket.timeout:
                continue
            except OSError:
                break
        with self.lock:
            if self.conn is conn:
                self.conn = None
                log("lock-screen helper stopped")

    def send(self, data):
        line = (json.dumps({k: data[k] for k in ("cmd", "arg", "x", "y", "text") if k in data})
                + "\n").encode()
        with self.lock:
            if self.conn:
                try:
                    self.conn.sendall(line)
                    return
                except OSError:
                    self._drop()
            self.pending.append((time.time(), line))
        self.ensure()

    def stop(self):
        with self.lock:
            if self.conn:
                log("PC unlocked - stopping the lock-screen helper")
            self._drop()

    def _drop(self):
        if self.conn:
            try:
                self.conn.shutdown(socket.SHUT_RDWR)
            except OSError:
                pass
            self.conn.close()
            self.conn = None


LOCK_INPUT = LockScreenInput()


_agent_cache = [0.0, False]


def agent_running():
    """Service side: is the user agent running? (cached briefly: mouse moves come fast)"""
    if time.time() - _agent_cache[0] > 1.0:
        _agent_cache[:] = [time.time(), port_in_use(AGENT_PORT)]
    return _agent_cache[1]


def lock_input_needed():
    """Service side: should the lock-screen helper handle mouse/keys right now?"""
    return not agent_running() or console_locked() is not False


# --------------------------------------------------------------------------- #
# Skip the lock-screen clock (Windows+L goes straight to the PIN box)
#
# The clock/picture screen ignores simulated key presses, so unlocking from the
# phone can't get past it. Windows can skip that screen:
#  * the "Do not display the lock screen" policy (NoLockScreen) - Pro/Enterprise;
#  * AllowLockScreen=0 in LogonUI's session data - also works on Home, but Windows
#    sets it back at every sign-in/unlock, so the service keeps setting it again.
# Turn off with:  PCRemote.exe --show-lock-clock
# --------------------------------------------------------------------------- #
POLICY_KEY = r"SOFTWARE\Policies\Microsoft\Windows\Personalization"
SESSION_DATA_KEY = r"SOFTWARE\Microsoft\Windows\CurrentVersion\Authentication\LogonUI\SessionData"


def _reg_get(key, name):
    import winreg
    try:
        with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, key, 0,
                            winreg.KEY_READ | winreg.KEY_WOW64_64KEY) as k:
            return winreg.QueryValueEx(k, name)[0]
    except OSError:
        return None


def _reg_set(key, name, value):
    import winreg
    with winreg.CreateKeyEx(winreg.HKEY_LOCAL_MACHINE, key, 0,
                            winreg.KEY_SET_VALUE | winreg.KEY_WOW64_64KEY) as k:
        winreg.SetValueEx(k, name, 0, winreg.REG_DWORD, value)


def _reg_delete(key, name):
    import winreg
    try:
        with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, key, 0,
                            winreg.KEY_SET_VALUE | winreg.KEY_WOW64_64KEY) as k:
            winreg.DeleteValue(k, name)
    except OSError:
        pass


def apply_lock_clock_setting(quiet=True):
    """Admin/SYSTEM: makes Windows skip (or show again) the lock-screen clock, per the
    'show_lock_clock' setting in config.json. Only writes when something differs."""
    if not IS_WINDOWS:
        return
    cfg = load_config()
    if not cfg.get("show_lock_clock"):
        if _reg_get(POLICY_KEY, "NoLockScreen") != 1:
            _reg_set(POLICY_KEY, "NoLockScreen", 1)
            if not cfg.get("set_no_lock_screen"):
                cfg["set_no_lock_screen"] = True
                save_config(cfg)
            log("lock-screen clock: turned on 'Do not display the lock screen'")
        if _reg_get(SESSION_DATA_KEY, "AllowLockScreen") != 0:
            try:  # only SYSTEM may be allowed to write here; the service keeps doing it
                _reg_set(SESSION_DATA_KEY, "AllowLockScreen", 0)
                if not quiet:
                    log("lock-screen clock: AllowLockScreen set to 0")
            except OSError as e:
                if not quiet:
                    log(f"lock-screen clock: AllowLockScreen not set here ({e}) - the service will")
    else:
        if cfg.get("set_no_lock_screen"):
            _reg_delete(POLICY_KEY, "NoLockScreen")
            cfg.pop("set_no_lock_screen", None)
            save_config(cfg)
            log("lock-screen clock: removed 'Do not display the lock screen'")
        if _reg_get(SESSION_DATA_KEY, "AllowLockScreen") == 0:
            try:
                _reg_set(SESSION_DATA_KEY, "AllowLockScreen", 1)
            except OSError:
                pass  # Windows sets it back by itself at the next sign-in


def lock_clock_keeper():
    """Service side: keeps the setting applied (Windows resets part of it at every unlock)."""
    while True:
        try:
            apply_lock_clock_setting()
        except Exception as e:
            log(f"lock-screen clock setting error: {e}")
        time.sleep(2)


def set_lock_clock(show):
    """--show-lock-clock / --skip-lock-clock from the command line (asks for admin)."""
    if IS_WINDOWS and not ctypes.windll.shell32.IsUserAnAdmin():
        flag = "--show-lock-clock" if show else "--skip-lock-clock"
        if run_elevated([flag]) is None:
            message_box("Not changed (admin permission is needed).", flags=0x30)
        return
    cfg = load_config()
    if show:
        cfg["show_lock_clock"] = True
    else:
        cfg.pop("show_lock_clock", None)
    save_config(cfg)
    try:
        apply_lock_clock_setting(quiet=False)
    except Exception as e:
        message_box(f"Couldn't change it: {e}", flags=0x30)
        return
    message_box("The lock-screen clock will show again when you press Windows+L.\n\n"
                "Note: unlocking from the phone then needs you to press Space on the PC first."
                if show else
                "Done. Windows+L now goes straight to the PIN box, so unlocking from the phone "
                "works without pressing Space.\n\nTo bring the clock back: PCRemote.exe --show-lock-clock")


# --------------------------------------------------------------------------- #
# Wake-on-LAN: let the phone turn the PC on (Ethernet; the BIOS setting is still needed)
# --------------------------------------------------------------------------- #
WOL_SETUP_PS = r"""
$ErrorActionPreference = 'SilentlyContinue'
# Fast startup makes some network cards ignore the wake signal after shutdown.
$p = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power'
if ((Get-ItemProperty $p).HiberbootEnabled -ne 0) {
  Set-ItemProperty $p -Name HiberbootEnabled -Value 0 -Type DWord; 'fast startup: turned off'
} else { 'fast startup: already off' }
$found = $false
foreach ($a in Get-NetAdapter -Physical | Where-Object { $_.MediaType -eq '802.3' }) {
  $found = $true
  "adapter: $($a.Name) - $($a.InterfaceDescription) - $($a.MacAddress) - $($a.Status)"
  $pm = Get-NetAdapterPowerManagement -Name $a.Name
  if ($pm -and $pm.WakeOnMagicPacket -ne 'Enabled') {
    Set-NetAdapterPowerManagement -Name $a.Name -WakeOnMagicPacket Enabled -NoRestart
    '  wake on magic packet: turned on'
  } elseif ($pm) { '  wake on magic packet: already on' }
  # Driver settings, only where the card has them (Realtek: S5WakeOnLan, Intel: EnablePME)
  foreach ($kw in '*WakeOnMagicPacket', 'S5WakeOnLan', 'EnablePME') {
    $prop = Get-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword $kw
    if ($prop) {
      if ("$($prop.RegistryValue)" -ne '1') {
        Set-NetAdapterAdvancedProperty -Name $a.Name -RegistryKeyword $kw -RegistryValue 1 -NoRestart
        "  ${kw}: turned on"
      } else { "  ${kw}: already on" }
    }
  }
  # "Allow this device to wake the computer"
  powercfg /deviceenablewake "$($a.InterfaceDescription)" | Out-Null
  if (powercfg /devicequery wake_armed | Select-String -SimpleMatch $a.InterfaceDescription) {
    '  allowed to wake the computer: yes'
  } else { '  allowed to wake the computer: NO (Device Manager > adapter > Power Management)' }
}
if (-not $found) { 'no Ethernet adapter found (Wake-on-LAN needs a network cable)' }
"""


def prepare_wake_on_lan():
    """Admin/SYSTEM: turns on what Windows needs for Wake-on-LAN (only changes what's off)."""
    if not IS_WINDOWS:
        return
    script = base64.b64encode(WOL_SETUP_PS.encode("utf-16-le")).decode()
    r = run_hidden(["powershell", "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass",
                    "-EncodedCommand", script], timeout=90)
    for line in (r.stdout or "").splitlines():
        if line.strip():
            log("wake-on-LAN: " + line.rstrip()[:200])


def wake_on_lan_keeper():
    """Service side: once per boot (after the network is up), re-checks the Wake-on-LAN
    settings - Windows updates and driver updates sometimes switch them back off."""
    time.sleep(60)
    try:
        prepare_wake_on_lan()
    except Exception as e:
        log(f"wake-on-LAN setup error: {e}")


def lock_input_keeper():
    """Service side: has the helper ready as soon as the PC locks (so the first press
    from the phone isn't delayed), and stops it a minute after the PC is unlocked."""
    unlocked_since = None
    while True:
        time.sleep(3)
        try:
            if lock_input_needed():
                unlocked_since = None
                LOCK_INPUT.ensure()
            else:
                unlocked_since = unlocked_since or time.time()
                if time.time() - unlocked_since > 60:
                    LOCK_INPUT.stop()
        except Exception as e:
            log(f"lock-screen helper error: {e}")


# --------------------------------------------------------------------------- #
# Windows / apps
# --------------------------------------------------------------------------- #
def list_windows():
    """Visible top-level app windows: [{hwnd, pid, name, title}]."""
    if not IS_WINDOWS:
        return [{"hwnd": 1, "pid": os.getpid(), "name": "python", "title": "Demo window"}]
    user32 = ctypes.windll.user32
    dwm = ctypes.windll.dwmapi
    out = []

    @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
    def cb(hwnd, _):
        try:
            if not user32.IsWindowVisible(hwnd) or user32.GetWindow(hwnd, 4):  # owned
                return True
            if user32.GetWindowLongW(hwnd, -20) & 0x80:  # WS_EX_TOOLWINDOW
                return True
            cloaked = ctypes.c_int(0)
            dwm.DwmGetWindowAttribute(hwnd, 14, ctypes.byref(cloaked), 4)
            if cloaked.value:
                return True
            n = user32.GetWindowTextLengthW(hwnd)
            if n == 0:
                return True
            buf = ctypes.create_unicode_buffer(n + 1)
            user32.GetWindowTextW(hwnd, buf, n + 1)
            if buf.value in ("Program Manager", "Windows Input Experience"):
                return True
            pid = ctypes.c_ulong()
            user32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
            try:
                name = psutil.Process(pid.value).name()
            except psutil.Error:
                name = "?"
            out.append({"hwnd": int(hwnd), "pid": pid.value,
                        "name": re.sub(r"\.exe$", "", name, flags=re.I), "title": buf.value[:80]})
        except Exception:
            pass
        return True

    user32.EnumWindows(cb, 0)
    return out[:40]


def close_window(hwnd):
    """Asks a window to close. Returns False if Windows blocked us (window runs as admin)."""
    if not IS_WINDOWS:
        return True
    u = ctypes.WinDLL("user32", use_last_error=True)
    u.PostMessageW.argtypes = [ctypes.c_void_p, ctypes.c_uint, ctypes.c_size_t, ctypes.c_ssize_t]
    return bool(u.PostMessageW(ctypes.c_void_p(hwnd), 0x0010, 0, 0))  # WM_CLOSE


CRITICAL_PROCESSES = {"system", "registry", "smss.exe", "csrss.exe", "wininit.exe",
                      "winlogon.exe", "services.exe", "lsass.exe", "lsaiso.exe", "svchost.exe",
                      "dwm.exe", "fontdrvhost.exe", "memory compression", "pcremote.exe"}


def service_request(data, conn=None):
    """SYSTEM service side of local requests: 'kill <pid>' from the agent,
    'secret <ticket>' from the unlock helper (each ticket works once, for 30 s), and
    'inputhelper <ticket>' from the lock-screen input helper (keeps the connection)."""
    h = re.fullmatch(rb"inputhelper ([0-9a-f]{32})\s*", data)
    if h:
        return None if conn and LOCK_INPUT.attach(h.group(1).decode(), conn) else b"no\n"
    t = re.fullmatch(rb"secret ([0-9a-f]{32})", data)
    if t:
        entry = UNLOCK_TICKETS.pop(t.group(1).decode(), None)
        if entry and time.time() - entry[1] < 30:
            return entry[0].encode("utf-8")
        return b""
    m = re.fullmatch(rb"kill (\d+)\s*", data)
    if not m:
        return b"?"
    try:
        p = psutil.Process(int(m.group(1)))
        if p.pid in (os.getpid(), os.getppid()) or p.name().lower() in CRITICAL_PROCESSES:
            return b"no"
        p.kill()
        log(f"closed {p.name()} for the agent")
        return b"ok"
    except psutil.Error:
        return b"gone"


def force_close(pid):
    """Ends a process; uses the SYSTEM service for programs running as admin (Task Manager)."""
    try:
        psutil.Process(pid).terminate()
        return True
    except psutil.NoSuchProcess:
        return True
    except psutil.AccessDenied:
        pass
    try:
        with socket.create_connection(("127.0.0.1", SERVICE_PORT), timeout=3) as c:
            c.sendall(f"kill {pid}".encode())
            return c.recv(16) in (b"ok", b"gone")
    except OSError:
        return False


def close_windows(wins):
    """Closes windows politely; windows that run as admin are ended instead."""
    blocked = {w["pid"] for w in wins if not close_window(w["hwnd"])}
    failed = [pid for pid in blocked if not force_close(pid)]
    if failed:
        raise ValueError("That app runs as administrator. Run PCRemote.exe again and click Yes "
                         "(allow admin) so PC Remote can close it.")


def focus_window(hwnd):
    if IS_WINDOWS:
        u = ctypes.windll.user32
        u.ShowWindow(ctypes.c_void_p(hwnd), 9)  # SW_RESTORE
        press("alt")  # lets us take focus
        u.SetForegroundWindow(ctypes.c_void_p(hwnd))


# Spoken name -> what to start. Anything else is looked up in the Start menu.
APP_ALIASES = {
    "chrome": "chrome", "google chrome": "chrome", "browser": "https://www.google.com",
    "edge": "msedge", "microsoft edge": "msedge", "firefox": "firefox",
    "notepad": "notepad", "calculator": "calc", "calc": "calc", "paint": "mspaint",
    "file explorer": "explorer", "explorer": "explorer", "files": "explorer",
    "my files": "explorer", "this pc": "explorer", "documents": "shell:Personal",
    "downloads": "shell:Downloads", "pictures": "shell:My Pictures", "music": "shell:My Music",
    "videos": "shell:My Video", "desktop folder": "shell:Desktop",
    "task manager": "taskmgr", "settings": "ms-settings:", "control panel": "control",
    "command prompt": "cmd", "cmd": "cmd", "terminal": "wt", "powershell": "powershell",
    "word": "winword", "microsoft word": "winword", "excel": "excel",
    "powerpoint": "powerpnt", "outlook": "outlook", "spotify": "spotify:",
    "steam": "steam://open/main", "store": "ms-windows-store:", "camera": "microsoft.windows.camera:",
    "snipping tool": "ms-screenclip:", "mail": "outlookmail:", "calendar": "outlookcal:",
    "clock": "ms-clock:", "alarm": "ms-clock:", "maps": "bingmaps:", "photos": "ms-photos:",
    "wifi settings": "ms-settings:network-wifi", "bluetooth": "ms-settings:bluetooth",
    "sound settings": "ms-settings:sound", "display settings": "ms-settings:display",
    "updates": "ms-settings:windowsupdate", "windows update": "ms-settings:windowsupdate",
}
WEBSITES = {
    "youtube": "https://www.youtube.com", "google": "https://www.google.com",
    "gmail": "https://mail.google.com", "netflix": "https://www.netflix.com",
    "facebook": "https://www.facebook.com", "instagram": "https://www.instagram.com",
    "twitter": "https://x.com", "x": "https://x.com", "reddit": "https://www.reddit.com",
    "twitch": "https://www.twitch.tv", "whatsapp": "https://web.whatsapp.com",
    "chatgpt": "https://chatgpt.com", "claude": "https://claude.ai",
    "google maps": "https://maps.google.com", "amazon": "https://www.amazon.com",
    "wikipedia": "https://www.wikipedia.org", "github": "https://github.com",
    "linkedin": "https://www.linkedin.com", "tiktok": "https://www.tiktok.com",
    "outlook online": "https://outlook.live.com", "google drive": "https://drive.google.com",
    "drive": "https://drive.google.com", "weather": "https://www.google.com/search?q=weather",
    "news": "https://news.google.com", "translate": "https://translate.google.com",
}
PROCESS_ALIASES = {"chrome": "chrome", "google chrome": "chrome", "edge": "msedge",
                   "word": "winword", "excel": "excel", "powerpoint": "powerpnt",
                   "calculator": "calculatorapp", "file explorer": "explorer",
                   "explorer": "explorer", "task manager": "taskmgr", "paint": "mspaint",
                   "teams": "ms-teams", "spotify": "spotify", "discord": "discord",
                   "steam": "steam", "notepad": "notepad", "firefox": "firefox"}

_start_apps_cache = {"time": 0, "apps": []}


def start_menu_apps():
    """[(name, launch_target)] for everything in the Start menu, including Store apps."""
    if time.time() - _start_apps_cache["time"] < 600:
        return _start_apps_cache["apps"]
    apps = []
    if IS_WINDOWS:
        r = run_hidden(["powershell", "-NoProfile", "-NonInteractive", "-Command",
                        "Get-StartApps | Select-Object Name,AppID | ConvertTo-Json -Compress"], 30)
        try:
            data = json.loads(r.stdout or "[]")
            if isinstance(data, dict):
                data = [data]
            apps += [(a["Name"], "shell:AppsFolder\\" + a["AppID"]) for a in data if a.get("Name")]
        except ValueError:
            pass
        for root in (os.path.join(PROGRAM_DATA, r"Microsoft\Windows\Start Menu\Programs"),
                     os.path.join(os.environ.get("APPDATA", ""), r"Microsoft\Windows\Start Menu\Programs"),
                     os.path.join(os.path.expanduser("~"), "Desktop")):
            for dirpath, _, files in os.walk(root):
                for f in files:
                    if f.lower().endswith((".lnk", ".url")):
                        apps.append((os.path.splitext(f)[0], os.path.join(dirpath, f)))
    _start_apps_cache.update(time=time.time(), apps=apps)
    return apps


def find_app(name):
    apps = start_menu_apps()
    if not apps:
        return None
    lower = {}
    for n, target in apps:
        lower.setdefault(n.lower(), (n, target))
    if name in lower:
        return lower[name]
    starts = [k for k in lower if k.startswith(name)]
    if starts:
        return lower[min(starts, key=len)]
    words = [k for k in lower if re.search(r"\b" + re.escape(name) + r"\b", k)]
    if words:
        return lower[min(words, key=len)]
    close = difflib.get_close_matches(name, list(lower), n=1, cutoff=0.7)
    return lower[close[0]] if close else None


def launch(target):
    if not IS_WINDOWS:
        log(f"(simulated) open {target}")
        return
    if target.startswith("shell:AppsFolder"):
        subprocess.Popen(["explorer.exe", target])
    else:
        os.startfile(target)


def clean_name(name):
    n = name.lower().strip(" .!?")
    n = re.sub(r"^(the|my|a)\s+", "", n)
    n = re.sub(r"\s+(app|application|program|website|site|please)$", "", n)
    return n.strip()


def open_thing(name):
    n = clean_name(name)
    if not n:
        raise ValueError("Open what?")
    if n in WEBSITES:
        launch(WEBSITES[n])
        return f"Opened {n}"
    if n in APP_ALIASES:
        try:
            launch(APP_ALIASES[n])
            return f"Opened {n}"
        except OSError:
            pass  # e.g. Chrome not installed in the usual way - try the Start menu
    if re.fullmatch(r"(https?://)?[\w-]+(\.[\w-]+)+(/\S*)?", n.replace(" dot ", ".")):
        url = n.replace(" dot ", ".")
        launch(url if url.startswith("http") else "https://" + url)
        return f"Opened {url}"
    found = find_app(n)
    if found:
        launch(found[1])
        return f"Opened {found[0]}"
    try:
        launch(n)  # maybe it's a registered program name
        return f"Opened {n}"
    except OSError:
        raise ValueError(f"Couldn't find an app called “{name}” on this PC")


def close_thing(name):
    n = clean_name(name)
    proc = PROCESS_ALIASES.get(n, n).replace(" ", "")
    wins = [w for w in list_windows()
            if proc in w["name"].lower() or n in w["title"].lower()]
    if wins:
        close_windows(wins)
        return f"Closed {name}"
    found = False
    for p in psutil.process_iter(["name"]):
        try:
            if proc and proc in (p.info["name"] or "").lower().replace(".exe", ""):
                found = True
                force_close(p.pid)
        except psutil.Error:
            pass
    if found:
        return f"Stopped {name}"
    raise ValueError(f"“{name}” doesn't seem to be open")


BROWSERS = ("chrome", "msedge", "firefox", "brave", "opera", "vivaldi", "iexplore")
BROWSER_NAMES = {"chrome", "google chrome", "edge", "microsoft edge", "firefox", "browser",
                 "brave", "opera", "google", "internet"}


def foreground():
    """(hwnd, process name, title) of the active window."""
    u = ctypes.windll.user32
    hwnd = u.GetForegroundWindow()
    pid = ctypes.c_ulong()
    u.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    n = u.GetWindowTextLengthW(hwnd)
    buf = ctypes.create_unicode_buffer(n + 1)
    u.GetWindowTextW(hwnd, buf, n + 1)
    try:
        name = psutil.Process(pid.value).name().lower().replace(".exe", "")
    except psutil.Error:
        name = ""
    return hwnd, name, buf.value


def focus_search(kind):
    """After opening a browser or YouTube: wait for its window and put the text cursor in
    the address bar / YouTube search box, so what you type next goes there."""
    if not IS_WINDOWS:
        log(f"(simulated) focus {kind} search")
        return True
    deadline = time.time() + (15 if kind == "youtube" else 10)
    while time.time() < deadline:
        hwnd, name, title = foreground()
        if name in BROWSERS and (kind != "youtube" or "youtube" in title.lower()):
            if kind == "youtube":
                time.sleep(2)          # let the page finish loading
                press_char("/")        # YouTube's "go to search box" key
            else:
                time.sleep(0.6)
                press("ctrl", "l")     # browser address bar (also searches Google)
            # put the mouse pointer near the top middle of the window, where the bar is
            rect = (ctypes.c_long * 4)()
            if ctypes.windll.user32.GetWindowRect(hwnd, rect):
                left, top, right, _ = rect
                y = top + (130 if kind == "youtube" else 60)
                ctypes.windll.user32.SetCursorPos((left + right) // 2, y)
            return True
        time.sleep(0.3)
    return False


def screenshot():
    """JPEG of all screens, kept under ~150 KB (public MQTT servers limit message size)."""
    from PIL import ImageGrab

    img = ImageGrab.grab(all_screens=True).convert("RGB")
    for size, quality in ((1600, 55), (1280, 45), (1024, 40), (800, 35)):
        small = img.copy()
        small.thumbnail((size, size))
        buf = io.BytesIO()
        small.save(buf, "JPEG", quality=quality, optimize=True)
        if buf.tell() <= 150_000:
            break
    return base64.b64encode(buf.getvalue()).decode()


def show_message(text):
    threading.Thread(target=message_box, args=(text, "Message from your phone", 0x40),
                     daemon=True).start()


# --------------------------------------------------------------------------- #
# Command handling
# --------------------------------------------------------------------------- #
NEEDS_USER = {"lock", "logoff", "open", "close", "closewin", "focuswin", "search", "youtube",
              "volume", "media", "type", "key", "screenshot", "apps", "message", "desktop",
              "screenoff", "mouse"}


def handle(cmd, arg, reply):
    secret = cmd in ("unlock", "type")  # never write passwords or typed text to the log
    log(f"command: {cmd} {arg!r}" if arg and not secret else f"command: {cmd}")
    if MODE == "service" and cmd in NEEDS_USER:
        reply(status("status", "Nobody is signed in on the PC, so it can't do that yet. "
                               "Power commands and status still work."))
        return

    if cmd == "status":
        reply(status())
    elif cmd == "explain":
        reply(status("status", "⚠ " + arg))
    elif cmd == "note":
        reply(status("status", arg))
    elif cmd == "unlock":
        code = unlock_with(arg)
        msg = UNLOCK_RESULTS.get(code, f"Couldn't unlock (code {code})")
        ok = code in (0, 4)
        if LAST_UNLOCK_STEPS:
            msg += "\n\nLock-screen clock:\n• " + "\n• ".join(LAST_UNLOCK_STEPS[:7])
        reply(status("status", ("🔓 " if ok else "⚠ ") + msg, unlocked=ok))
    elif cmd in ("shutdown", "restart"):
        word = "Restarting" if cmd == "restart" else "Shutting down"
        reply(status("off", f"{word} in {SHUTDOWN_DELAY} s"))
        do_power(cmd)
    elif cmd == "cancel":
        reply(status("status", "Shutdown cancelled" if do_cancel() else "Nothing to cancel"))
    elif cmd in ("sleep", "hibernate"):
        reply(status("off", "Going to sleep" if cmd == "sleep" else "Hibernating"))
        time.sleep(2)
        do_power(cmd)
    elif cmd == "logoff":
        reply(status("status", "Signing out"))
        do_power("logoff")
    elif cmd == "lock":
        do_power("lock")
        reply(status("status", "Screen locked"))
    elif cmd == "open":
        msg = open_thing(arg)
        n = clean_name(arg)
        kind = "youtube" if n == "youtube" else "browser" if n in BROWSER_NAMES else None
        if kind and focus_search(kind):
            reply(status("status", msg + " - type your search", focus=kind))
        else:
            reply(status("status", msg))
    elif cmd == "close":
        reply(status("status", close_thing(arg)))
    elif cmd == "closewin":
        w = [x for x in list_windows() if x["hwnd"] == int(arg)]
        close_windows(w or [{"hwnd": int(arg), "pid": 0}])
        time.sleep(1)
        reply(status("apps", "Closed", windows=list_windows()))
    elif cmd == "focuswin":
        focus_window(int(arg))
        reply(status("status", "Brought to front"))
    elif cmd == "search":
        launch("https://www.google.com/search?q=" + urllib.parse.quote_plus(arg))
        reply(status("status", f"Searching Google for “{arg}”"))
    elif cmd == "youtube":
        launch("https://www.youtube.com/results?search_query=" + urllib.parse.quote_plus(arg))
        reply(status("status", f"Searching YouTube for “{arg}”"))
    elif cmd == "volume":
        if arg == "up":
            press("volume_up", times=5)
        elif arg == "down":
            press("volume_down", times=5)
        elif arg in ("mute", "unmute"):
            press("volume_mute")
        else:
            set_volume(int(arg))
        reply(status("status", f"Volume {arg}{'%' if arg.isdigit() else ''}"))
    elif cmd == "media":
        if arg not in ("playpause", "next", "previous", "stop"):
            raise ValueError("Unknown media key")
        press(arg)
        reply(status("status", {"playpause": "Play/pause", "next": "Next track",
                                "previous": "Previous track", "stop": "Stopped"}[arg]))
    elif cmd in ("key", "type") and is_locked():
        # Windows ignores input from here on the lock screen; the SYSTEM service does it.
        if cmd == "key" and not [k for k in arg.lower().split("+") if k in VK]:
            raise ValueError(f"Unknown key: {arg}")
        if not port_in_use(SERVICE_PORT):
            raise ValueError("The PC is locked. Keys and mouse on the lock screen need the full "
                             "setup: run PCRemote.exe on the PC and click Yes (allow admin).")
        reply(status("status", f"Pressed {arg} on the lock screen" if cmd == "key"
                     else f"Typed {len(arg)} characters on the lock screen"))
    elif cmd == "type":
        type_text(arg)
        reply(status("status", f"Typed {len(arg)} characters"))
    elif cmd == "key":
        keys = [k for k in arg.lower().split("+") if k in VK]
        if not keys:
            raise ValueError(f"Unknown key: {arg}")
        press(*keys)
        reply(status("status", f"Pressed {arg}"))
    elif cmd == "screenoff":
        if IS_WINDOWS:  # WM_SYSCOMMAND / SC_MONITORPOWER / off; any mouse move wakes it
            ctypes.windll.user32.PostMessageW(0xFFFF, 0x0112, 0xF170, 2)
        reply(status("status", "Screen turned off"))
    elif cmd == "desktop":
        press("win", "d")
        reply(status("status", "Showing desktop"))
    elif cmd == "screenshot":
        reply(status("screenshot", "Screenshot", image=screenshot()))
    elif cmd == "apps":
        reply(status("apps", "", windows=list_windows()))
    elif cmd == "mouse":  # normally handled on the fast path in Server
        mouse(arg)
    elif cmd == "message":
        show_message(arg)
        reply(status("status", "Message shown on the PC"))
    else:
        reply(status("status", f"Unknown command: {cmd}"))


class Server:
    def __init__(self, code):
        self.key = key_for(code)
        self.base = topics(code)
        self.seen = deque(maxlen=3000)
        self.links = [Link(h, p, t, self.base, self.key, self.on_payload) for h, p, t in BROKERS]

    def active(self):
        # The SYSTEM service only acts while the user agent isn't running.
        return MODE == "agent" or not port_in_use(AGENT_PORT)

    def publish(self, sub, obj, retain=False):
        for link in self.links:
            try:
                link.publish(sub, obj, retain)
            except Exception as e:
                log(f"publish failed on {link.host}: {e}")

    def on_payload(self, payload):
        try:
            data = decrypt(self.key, payload)
        except Exception:
            return  # not for us, or tampered with
        req_id = str(data.get("id", ""))
        skew = time.time() - int(data.get("t", 0))
        if abs(skew) > MAX_CLOCK_SKEW:
            # Stale or replayed - or the PC's clock is wrong. Say so instead of staying silent.
            if req_id not in self.seen and data.get("cmd") not in ("mouse", "kbd") and self.active_for(data):
                self.seen.append(req_id)
                threading.Thread(target=self.run, daemon=True, args=(
                    "explain", f"The PC's clock is {abs(skew) / 60:.0f} minutes off from the phone, "
                               "so it ignored this for safety. Fix the PC's date & time "
                               "(Settings → Time & language → Set time automatically).", req_id)).start()
            return
        if req_id in self.seen:
            return  # same command via the second server, or a replay
        self.seen.append(req_id)
        cmd, arg = str(data.get("cmd", "")), str(data.get("arg", ""))
        if cmd == "unlock":
            # Only the SYSTEM part can type on the lock screen.
            log("unlock request received")
            if MODE == "service":
                threading.Thread(target=self.run, daemon=True, args=(cmd, arg, req_id)).start()
            elif not port_in_use(SERVICE_PORT):
                threading.Thread(target=self.run, daemon=True, args=(
                    "explain", "Fingerprint unlock needs the full setup: run PCRemote.exe on the PC "
                               "and click Yes (allow admin).", req_id)).start()
            return
        if MODE == "service" and cmd in LOCK_INPUT_CMDS:
            # Mouse/keys on the lock or sign-in screen: only SYSTEM can do them there.
            try:
                agent = agent_running()
                if agent and console_locked() is False:
                    return  # unlocked: the agent does it
                LOCK_INPUT.send(data)
                if not agent and cmd in ("key", "type"):  # nobody else will answer
                    note = (f"Pressed {arg} on the sign-in screen" if cmd == "key"
                            else f"Typed {len(arg)} characters on the sign-in screen")
                    threading.Thread(target=self.run, daemon=True, args=("note", note, req_id)).start()
            except Exception as e:
                log(f"{cmd} error: {e}")
            return
        if not self.active():
            return
        if cmd in ("mouse", "kbd"):  # mouse mode fast path: in order, no reply, no thread
            if MODE == "agent":
                try:
                    if is_locked():
                        if not port_in_use(SERVICE_PORT):
                            log(f"{cmd} ignored: the PC is locked and the full setup isn't installed")
                        return  # Windows ignores our input on the lock screen; the service does it
                    do_input(cmd, arg, data)
                except Exception as e:
                    log(f"{cmd} error: {e}")
            return
        threading.Thread(target=self.run, daemon=True, args=(cmd, arg, req_id)).start()

    def active_for(self, data):
        """Whether this process is the one that should answer this command."""
        if data.get("cmd") == "unlock":
            return MODE == "service" or not port_in_use(SERVICE_PORT)
        return self.active()

    def run(self, cmd, arg, req_id):
        def reply(payload):
            payload["re"] = req_id
            self.publish("r", payload)
            if payload.get("type") in ("status", "off"):
                self.publish("s", {k: v for k, v in payload.items() if k != "re"}, retain=True)
            if cmd in ("sleep", "hibernate"):
                for link in self.links:
                    link.say_offline()

        try:
            handle(cmd, arg, reply)
        except Exception as e:
            log(f"command error: {e}")
            reply(status("status", f"⚠ {e}"))

    def serve(self):
        """Keeps the app's live status fresh; the connections run in the background."""
        kind = "online"
        locked = None
        last = 0
        announced = time.time()
        while True:
            if time.time() - announced >= PRESENCE_EVERY:
                announced = time.time()
                for link in self.links:
                    try:
                        link.announce()
                    except Exception as e:
                        log(f"announce failed on {link.host}: {e}")
            try:
                now_locked = is_locked() if MODE == "agent" else True
                if self.active() and (time.time() - last >= STATUS_EVERY or now_locked != locked):
                    self.publish("s", status(kind), retain=True)  # also right away on lock/unlock
                    kind = "heartbeat"
                    last = time.time()
                locked = now_locked
            except Exception as e:
                log(f"status error: {e}")
            time.sleep(2)


# --------------------------------------------------------------------------- #
# Installation (Task Scheduler, autostart, Apps & features entry)
# --------------------------------------------------------------------------- #
def task_xml(command, arguments, trigger_xml, principal_xml):
    return f"""<?xml version="1.0" encoding="UTF-16"?>
<Task version="1.2" xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task">
  <RegistrationInfo><Description>PC Remote - control this PC from your phone</Description></RegistrationInfo>
  <Triggers>
    {trigger_xml}
    <TimeTrigger>
      <Repetition><Interval>PT5M</Interval><StopAtDurationEnd>false</StopAtDurationEnd></Repetition>
      <StartBoundary>2020-01-01T00:00:00</StartBoundary>
      <Enabled>true</Enabled>
    </TimeTrigger>
  </Triggers>
  <Principals><Principal id="Author">{principal_xml}</Principal></Principals>
  <Settings>
    <MultipleInstancesPolicy>IgnoreNew</MultipleInstancesPolicy>
    <DisallowStartIfOnBatteries>false</DisallowStartIfOnBatteries>
    <StopIfGoingOnBatteries>false</StopIfGoingOnBatteries>
    <AllowHardTerminate>true</AllowHardTerminate>
    <StartWhenAvailable>true</StartWhenAvailable>
    <RunOnlyIfNetworkAvailable>false</RunOnlyIfNetworkAvailable>
    <IdleSettings><StopOnIdleEnd>false</StopOnIdleEnd><RestartOnIdle>false</RestartOnIdle></IdleSettings>
    <AllowStartOnDemand>true</AllowStartOnDemand>
    <Enabled>true</Enabled>
    <Hidden>false</Hidden>
    <RunOnlyIfIdle>false</RunOnlyIfIdle>
    <WakeToRun>false</WakeToRun>
    <ExecutionTimeLimit>PT0S</ExecutionTimeLimit>
    <Priority>7</Priority>
    <RestartOnFailure><Interval>PT1M</Interval><Count>999</Count></RestartOnFailure>
  </Settings>
  <Actions Context="Author"><Exec><Command>"{command}"</Command><Arguments>{arguments}</Arguments></Exec></Actions>
</Task>"""


def create_task(name, xml):
    path = os.path.join(tempfile.gettempdir(), f"pcremote-{name}.xml")
    with open(path, "w", encoding="utf-16") as f:
        f.write(xml)
    r = run_hidden(["schtasks", "/create", "/tn", f"{TASK_FOLDER}\\{name}", "/xml", path, "/f"])
    os.remove(path)
    if r.returncode != 0:
        raise RuntimeError(f"schtasks {name}: {r.stderr or r.stdout}")


def stop_other_copies():
    """Kills other running PCRemote.exe processes (old versions), but not ourselves or
    the copy that launched us (a packaged exe runs as launcher + program = 2 processes)."""
    keep = {os.getpid(), os.getppid()}
    if "--keep" in sys.argv:
        keep |= {int(x) for x in sys.argv[sys.argv.index("--keep") + 1].split(",") if x}
    for p in psutil.process_iter(["name", "pid"]):
        try:
            if (p.info["name"] or "").lower() == EXE_NAME.lower() and p.pid not in keep:
                p.kill()
        except psutil.Error:
            pass
    time.sleep(1)


def copy_self(folder):
    os.makedirs(folder, exist_ok=True)
    target = os.path.join(folder, EXE_NAME)
    if os.path.normcase(os.path.abspath(sys.executable)) != os.path.normcase(target):
        for _ in range(10):
            try:
                shutil.copy2(sys.executable, target)
                break
            except PermissionError:  # old copy still closing
                time.sleep(1)
        else:
            raise RuntimeError("Couldn't replace the old PCRemote.exe - is it still running?")
    return target


def register_uninstall(hive_admin, exe):
    import winreg

    hive = winreg.HKEY_LOCAL_MACHINE if hive_admin else winreg.HKEY_CURRENT_USER
    key = winreg.CreateKey(hive, r"Software\Microsoft\Windows\CurrentVersion\Uninstall\PCRemote")
    for name, value in (("DisplayName", APP_NAME), ("DisplayVersion", VERSION),
                        ("Publisher", "PC Remote"), ("DisplayIcon", exe),
                        ("UninstallString", f'"{exe}" --uninstall')):
        winreg.SetValueEx(key, name, 0, winreg.REG_SZ, value)
    winreg.SetValueEx(key, "NoModify", 0, winreg.REG_DWORD, 1)
    winreg.SetValueEx(key, "NoRepair", 0, winreg.REG_DWORD, 1)
    winreg.CloseKey(key)


def set_run_key(exe):
    import winreg

    key = winreg.OpenKey(winreg.HKEY_CURRENT_USER,
                         r"Software\Microsoft\Windows\CurrentVersion\Run", 0, winreg.KEY_SET_VALUE)
    try:
        if exe:
            winreg.SetValueEx(key, "PCRemote", 0, winreg.REG_SZ, f'"{exe}" --agent')
        else:
            try:
                winreg.DeleteValue(key, "PCRemote")
            except FileNotFoundError:
                pass
    finally:
        winreg.CloseKey(key)


def install_admin(user):
    """Runs elevated: copy to Program Files, create both scheduled tasks, start them."""
    run_hidden(["schtasks", "/end", "/tn", f"{TASK_FOLDER}\\Service"])
    run_hidden(["schtasks", "/end", "/tn", f"{TASK_FOLDER}\\Agent"])
    stop_other_copies()
    exe = copy_self(ADMIN_INSTALL_DIR)
    create_task("Service", task_xml(
        exe, "--service", "<BootTrigger><Enabled>true</Enabled></BootTrigger>",
        "<UserId>S-1-5-18</UserId><RunLevel>HighestAvailable</RunLevel>"))
    create_task("Agent", task_xml(
        exe, "--agent", f"<LogonTrigger><Enabled>true</Enabled><UserId>{user}</UserId></LogonTrigger>",
        f"<UserId>{user}</UserId><LogonType>InteractiveToken</LogonType><RunLevel>LeastPrivilege</RunLevel>"))
    register_uninstall(True, exe)
    try:
        apply_lock_clock_setting(quiet=False)
    except Exception as e:
        log(f"lock-screen clock setting error: {e}")
    try:
        prepare_wake_on_lan()
    except Exception as e:
        log(f"wake-on-LAN setup error: {e}")
    run_hidden(["schtasks", "/run", "/tn", f"{TASK_FOLDER}\\Service"])
    run_hidden(["schtasks", "/run", "/tn", f"{TASK_FOLDER}\\Agent"])


def install_user():
    """No admin: copy to the user's folder and start at sign-in."""
    stop_other_copies()
    exe = copy_self(USER_INSTALL_DIR)
    set_run_key(exe)
    register_uninstall(False, exe)
    subprocess.Popen([exe, "--agent"], close_fds=True)
    return exe


def run_elevated(args):
    """Starts this exe as admin (Windows shows its permission prompt). Returns the exit code."""
    from ctypes import wintypes

    class SHELLEXECUTEINFO(ctypes.Structure):
        _fields_ = [("cbSize", wintypes.DWORD), ("fMask", ctypes.c_ulong),
                    ("hwnd", wintypes.HWND), ("lpVerb", wintypes.LPCWSTR),
                    ("lpFile", wintypes.LPCWSTR), ("lpParameters", wintypes.LPCWSTR),
                    ("lpDirectory", wintypes.LPCWSTR), ("nShow", ctypes.c_int),
                    ("hInstApp", wintypes.HINSTANCE), ("lpIDList", ctypes.c_void_p),
                    ("lpClass", wintypes.LPCWSTR), ("hkeyClass", wintypes.HKEY),
                    ("dwHotKey", wintypes.DWORD), ("hIcon", wintypes.HANDLE),
                    ("hProcess", wintypes.HANDLE)]

    info = SHELLEXECUTEINFO()
    info.cbSize = ctypes.sizeof(info)
    info.fMask = 0x40  # SEE_MASK_NOCLOSEPROCESS
    info.lpVerb = "runas"
    info.lpFile = sys.executable
    info.lpParameters = subprocess.list2cmdline(args)
    info.nShow = 0
    if not ctypes.windll.shell32.ShellExecuteExW(ctypes.byref(info)):
        return None  # user said no
    ctypes.windll.kernel32.WaitForSingleObject(info.hProcess, 120000)
    code = wintypes.DWORD()
    ctypes.windll.kernel32.GetExitCodeProcess(info.hProcess, ctypes.byref(code))
    ctypes.windll.kernel32.CloseHandle(info.hProcess)
    return code.value


def current_user():
    return f"{os.environ.get('USERDOMAIN', '')}\\{os.environ.get('USERNAME', '')}".strip("\\")


def installed_exe():
    for folder in (ADMIN_INSTALL_DIR, USER_INSTALL_DIR):
        p = os.path.join(folder, EXE_NAME)
        if os.path.exists(p):
            return p
    return None


def install():
    """First run (or running a new version): set everything up."""
    answer = message_box(
        "Set up PC Remote so it always runs - after restarts, after power cuts and even "
        "before you sign in?\n\n"
        "Click Yes, then allow the Windows permission prompt (recommended).\n"
        "Click No to only run it while you're signed in.",
        flags=0x4 | 0x20)
    if answer == 6:
        code = run_elevated(["--install-admin", "--user", current_user(),
                             "--keep", f"{os.getpid()},{os.getppid()}"])
        if code == 0:
            set_run_key(None)  # the scheduled task replaces the Run key
            return "full"
        if code is not None:
            message_box("Full setup didn't work, so PC Remote will run whenever you're signed in "
                        "instead.\n\nDetails are in %PROGRAMDATA%\\PCRemote\\install.log",
                        flags=0x30)
    install_user()
    return "user"


def uninstall():
    if IS_WINDOWS:
        if os.path.exists(os.path.join(ADMIN_INSTALL_DIR, EXE_NAME)) and not ctypes.windll.shell32.IsUserAnAdmin():
            if run_elevated(["--uninstall", "--keep", f"{os.getpid()},{os.getppid()}"]) is None:
                return
        else:
            for t in ("Service", "Agent"):
                run_hidden(["schtasks", "/end", "/tn", f"{TASK_FOLDER}\\{t}"])
                run_hidden(["schtasks", "/delete", "/tn", f"{TASK_FOLDER}\\{t}", "/f"])
            run_hidden(["schtasks", "/delete", "/tn", TASK_FOLDER, "/f"])
            try:  # give the lock-screen clock back
                cfg = load_config()
                cfg["show_lock_clock"] = True
                save_config(cfg)
                apply_lock_clock_setting()
            except Exception:
                pass
            import winreg

            for hive in (winreg.HKEY_LOCAL_MACHINE, winreg.HKEY_CURRENT_USER):
                try:
                    winreg.DeleteKey(hive, r"Software\Microsoft\Windows\CurrentVersion\Uninstall\PCRemote")
                except OSError:
                    pass
            try:
                set_run_key(None)
            except OSError:
                pass
            stop_other_copies()
            for folder in (ADMIN_INSTALL_DIR, USER_INSTALL_DIR):
                # can't delete our own running exe directly: let cmd do it after we exit
                subprocess.Popen(f'cmd /c timeout /t 3 >nul & rmdir /s /q "{folder}"',
                                 shell=True, creationflags=0x08000000)
            if "--quiet" in sys.argv:
                return
    message_box("PC Remote has been removed from this PC.")


def show_code(code, extra=""):
    message_box(
        "Open the PC Remote app on your phone, tap “Add PC” and enter this code:\n\n"
        f"        {code}\n\n"
        f"{extra}"
        "Open PC Remote again any time to see this code.\n"
        "Keep it private: anyone who has it can control this PC.")


# --------------------------------------------------------------------------- #
# Entry points
# --------------------------------------------------------------------------- #
def get_code(reset=False):
    cfg = load_config()
    if not cfg.get("code") or reset:
        cfg["code"] = new_code()
        save_config(cfg)
    return cfg["code"]


def run_forever(port):
    if hold_port(port, service_request if MODE == "service" else None) is None:
        return  # already running
    if MODE == "agent" and IS_WINDOWS:
        try:
            ctypes.windll.user32.SetProcessDPIAware()  # full-resolution screenshots
        except Exception:
            pass
    code = None
    while not code:
        code = load_config().get("code")
        if not code:
            if MODE == "service":
                time.sleep(10)  # wait for the user to run the setup
            else:
                code = get_code()
    log(f"PC Remote {VERSION} started")
    if MODE == "service":
        threading.Thread(target=agent_watchdog, daemon=True).start()
        threading.Thread(target=lock_input_keeper, daemon=True).start()
        threading.Thread(target=lock_clock_keeper, daemon=True).start()
        threading.Thread(target=wake_on_lan_keeper, daemon=True).start()
    server = None
    while True:
        try:
            server = server or Server(code)  # one set of connections per process
            server.serve()
        except Exception as e:
            log(f"crashed, restarting: {e}")
            time.sleep(5)


def agent_watchdog():
    """Service mode: if someone is signed in but the agent isn't running, start it."""
    missing_since = None
    while True:
        time.sleep(15)
        try:
            signed_in = any(p.info["name"] and p.info["name"].lower() == "explorer.exe"
                            for p in psutil.process_iter(["name"]))
            if signed_in and not port_in_use(AGENT_PORT):
                missing_since = missing_since or time.time()
                if time.time() - missing_since > 20:
                    log("agent not running - starting it")
                    run_hidden(["schtasks", "/run", "/tn", f"{TASK_FOLDER}\\Agent"])
                    missing_since = None
            else:
                missing_since = None
        except Exception as e:
            log(f"watchdog error: {e}")


def main():
    global MODE
    args = sys.argv[1:]

    if "--logon-typer" in args:  # started by the service on the sign-in screen
        i = args.index("--logon-typer")
        sys.exit(logon_typer(args[i + 1] if i + 1 < len(args) else ""))
    if "--lock-input" in args:  # started by the service on the lock / sign-in screen
        i = args.index("--lock-input")
        sys.exit(lock_input_helper(args[i + 1] if i + 1 < len(args) else ""))
    if "--service" in args:
        MODE = "service"
        run_forever(SERVICE_PORT)
        return
    if "--agent" in args or "--background" in args:
        run_forever(AGENT_PORT)
        return
    if "--install-admin" in args:
        MODE = "service"  # log into ProgramData
        try:
            user = args[args.index("--user") + 1] if "--user" in args else current_user()
            install_admin(user)
            sys.exit(0)
        except Exception as e:
            os.makedirs(DATA_DIR, exist_ok=True)
            with open(os.path.join(DATA_DIR, "install.log"), "a", encoding="utf-8") as f:
                f.write(f"{datetime.now()}: {e}\n")
            sys.exit(1)
    if "--uninstall" in args:
        uninstall()
        return
    if "--show-lock-clock" in args or "--skip-lock-clock" in args:
        set_lock_clock("--show-lock-clock" in args)
        return

    # Normal double-click.
    reset = "--reset" in args
    code = get_code(reset)
    if not IS_WINDOWS or not FROZEN:
        run_forever(AGENT_PORT)  # running from source: just run in the foreground
        return

    here = os.path.normcase(os.path.abspath(sys.executable))
    installed = installed_exe()
    agent_running = port_in_use(AGENT_PORT)
    if reset or not installed or here != os.path.normcase(installed) or not agent_running:
        if installed and here == os.path.normcase(installed) and not reset:
            # Installed copy opened by hand while the agent was stopped: start it.
            subprocess.Popen([installed, "--agent"], close_fds=True)
            show_code(code)
            return
        how = install()
        extra = ("✔ Installed. It now starts with Windows (even before you sign in) and "
                 "restarts itself if it stops.\n\n" if how == "full" else
                 "✔ Installed. It starts whenever you sign in to Windows.\n\n")
        show_code(code, extra)
        return
    show_code(code)


if __name__ == "__main__":
    main()
