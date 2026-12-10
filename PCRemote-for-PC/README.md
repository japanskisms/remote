# PC Remote

Full control of your Windows PCs from your Android phone, from anywhere (Wi-Fi or mobile data):
see if they're on, shut down, restart, open apps and websites, control volume and music,
use your phone as a **touchpad and keyboard**, take screenshots, close windows.
Use buttons, typed commands or your voice.

You don't need an account, a bot or any router setup. Phone and PC stay connected through
free public MQTT servers (broker.emqx.io and broker.hivemq.com; the PC uses both, so one being
down doesn't matter). Everything is **end-to-end encrypted** with your PC's code: the servers
only see scrambled data and can't send commands. Online/offline shows up instantly.

## Setup

**On each PC**
1. Get `PCRemote.exe`: double-click `build.bat` (it installs Python if needed and builds the exe).
2. Double-click `PCRemote.exe` and click **Yes**, then allow the Windows permission prompt.
3. It shows your code, for example `K7P2-9XQM-3RTA`.

After that, PC Remote is installed and always running:
- **At boot, before anyone signs in.** At the sign-in screen you can still see the status and
  shut down or restart.
- **After you sign in.** Everything works.
- **If it crashes or gets closed,** it comes back within about a minute (Windows Task Scheduler
  re-checks it every 5 minutes, and the boot-time part restarts the signed-in part).

If you click **No** at step 2, it only runs while you're signed in.

**On your phone**
1. Install `android/PCRemote.apk`. Allow "Install unknown apps" if asked.
2. Tap **Add a PC**, type the code and optionally a name. Repeat for every PC.

## What you can do

The home screen lists all your PCs with a live 🟢 Online / 🔴 Offline dot and when each was
last seen. Tap a PC for full control. Long-press it to rename, show its code or remove it.

| Area | Buttons | Say or type, for example |
|---|---|---|
| Power | Shut down, Restart, Sleep, Lock, Sign out, Cancel | “shut down”, “restart”, “lock”, “cancel” |
| Apps & websites | Chrome, YouTube, Spotify, Notepad, Files, Calculator, Task Manager, Settings, Other… | “open chrome”, “open discord”, “open netflix”, “open bbc.com”, “close chrome” |
| Search | | “search for weather in Zagreb”, “play lofi on youtube” |
| Sound & music | Vol −/+, Mute, Prev, Play/Pause, Next, volume slider | “volume 30”, “louder”, “mute”, “next song”, “pause” |
| Screen | Screenshot, Open apps (with Show / ✕ close), Desktop, Screen off | “take a screenshot”, “what's open”, “show desktop”, “turn off the screen” |
| Keyboard | Type text, Enter, Esc, Alt+F4 | “type hello world” |
| Messages | Message | “say dinner is ready” (shows a pop-up on the PC) |
| Status | Refresh | “is my PC on?” |
| Mouse & keyboard | Touchpad: slide to move, tap to click, two-finger tap = right click, two fingers = scroll. Left/Right/Double/Drag buttons, a live keyboard and arrow/Esc/Tab/Win keys | |

“open …” works for **any** app in the Start menu (including Microsoft Store apps), plus
common websites. After opening Chrome (or another browser) or YouTube, the text cursor is
put in the address bar or YouTube search box and the app asks what to search for.
Apps that run as administrator (like Task Manager) can be closed when PC Remote was set up
with admin rights (you clicked **Yes** at setup). Shutdown, restart, sleep and sign out always ask “are you sure?” first.
Shutdown and restart wait 30 seconds, so you can still press Cancel.

Voice uses your phone's built-in speech recognition, and the commands are English.

### Fingerprint unlock 🔓
Unlock a locked PC (or sign in after a restart) with your phone's fingerprint.

1. In the app, open a PC's **⋮** menu → **Set up fingerprint unlock**.
2. Type the **PIN or password you use on that PC's lock screen**. If the lock screen asks
   for a PIN (Windows Hello), save the PIN; if it asks for a password, save the password.
3. Touch the fingerprint sensor to save it.

If your lock screen opens on fingerprint, face or password, the PC switches to the PIN box by
itself (it clicks **Sign-in options** → **PIN**), so saving your PIN is enough.

Then when the PC shows 🔒 **Locked**, tap **🔓 Unlock** (bottom bar, the home list, or say
“unlock”) and touch the sensor. The PC types it on the lock screen and presses Enter.

How it's protected:
- The PIN/password is encrypted with a key in the phone's secure hardware that only works
  right after your fingerprint (or your phone's own PIN/pattern, if the fingerprint is locked
  out after too many tries). If fingerprints on the phone change, it's deleted and you set it
  up again.
- It's sent end-to-end encrypted, only when you unlock, and each request works only once.
- On the PC it's never written to disk or to the logs. The PC only types it if the lock or
  sign-in screen is actually showing.

After the fingerprint, a pop-up shows what the PC answered. If it fails, the reason is shown
there, and details are in `C:\ProgramData\PCRemote\pcremote-service.log` and
`pcremote-helper.log` (the PIN/password is never written to them).
The PC's clock must be roughly right (within 10 minutes of the phone).

Needs the full PC setup (you clicked **Yes**). It doesn't work if Windows requires pressing
Ctrl+Alt+Del before signing in, or if the sign-in screen only allows face or fingerprint
sign-in for Microsoft accounts (Settings → Accounts → Sign-in options → "For improved
security, only allow Windows Hello sign-in…" must be off to use a password).

### Lock-screen clock is skipped
Windows' lock-screen clock/picture (what you see after Windows+L) ignores key presses sent
by programs, so the phone couldn't get past it. With the full setup, PC Remote makes Windows
skip that screen: **Windows+L goes straight to the PIN box**, and unlocking from the phone
works without pressing Space on the PC.

- Bring the clock back: run `PCRemote.exe --show-lock-clock` (click Yes).
- Skip it again: `PCRemote.exe --skip-lock-clock`.
- Uninstalling PC Remote brings the clock back.

### Mouse and keys on the lock screen
Mouse mode, keys (Space, Enter, …) and typing also work while the PC is locked or showing
the sign-in screen. Windows ignores input from normal programs there, so the PC's SYSTEM
part (full setup, you clicked **Yes**) keeps a small helper on the lock screen while the PC
is locked and does the clicks and key presses through it. It stops a minute after you
unlock. Its log is `C:\ProgramData\PCRemote\pcremote-lockinput.log`.

### Foldable phones (Galaxy Z Fold)
The app adapts when you fold or unfold, without losing your place:
- **Folded (cover screen):** one column, with Mouse / Voice / Power buttons at the bottom
  for one-handed use.
- **Unfolded:** PCs side by side on the home screen, and the controls in two columns.
- **Mouse mode, sideways and unfolded:** keys on the top half, touchpad on the bottom half,
  split at the fold. Half-fold the phone (Flex mode) and use it like a laptop.
- **Mouse mode, sideways and folded:** touchpad left, keys right.

## Good to know
- **Keep your codes private.** Anyone with a code can control that PC. To make a new code, run
  `PCRemote.exe --reset` on the PC, then remove and re-add the PC in the app.
- **Offline** means the PC isn't connected: it's off, asleep or has no internet. A clean
  shutdown shows up immediately; a power cut or lost connection within about 45 seconds.
- The PC repeats "online" every 20 seconds, so a brief connection drop can't leave it
  showing offline for long.
- If online/offline seems wrong, check that the PC can reach port 8883 (some company or school
  networks block it).
- **Turning a PC on (Wake-on-LAN):** works for a PC on a network cable. PC Remote turns on
  the Windows settings it needs (fast startup off, "Wake on Magic Packet", "allow this device
  to wake the computer") and checks them at every boot; you only need to enable **Wake on LAN**
  (or "Power On by PCI-E") once in the PC's BIOS, and turn **ErP** off if it has it. The phone
  sends the wake signal over your home Wi-Fi, so it only works when the phone is on the same
  network as the PC. Setup results are in `pcremote-service.log` (lines `wake-on-LAN:`).
- To get a PC back after a power cut, turn on "Restore on AC power loss" (or similar) in the
  PC's BIOS.
- Commands sent while a PC is off are ignored when it comes back on.
- Windows may warn about an unknown app the first time: click **More info**, then **Run anyway**.
- Uninstall: **Settings → Apps → PC Remote → Uninstall**, or run `PCRemote.exe --uninstall`.
- Logs: `%PROGRAMDATA%\PCRemote\` (boot-time part) and `%LOCALAPPDATA%\PCRemote\` (signed-in part).

## Building
- **PC:** `build.bat` on Windows, or the GitHub Actions workflow, which builds the exe and the apk.
- **Android:** `android/build.sh` on Ubuntu (no Android Studio needed), see the comment at the top.
