# Phone app patch

The Android app's source code is lost, so changes are made to the disassembled bytecode
(smali) of `PCRemote.apk` (version 3.4) and the app is re-signed with a new key.

Changes:
- **⚡ Turn on PC (Wake-on-LAN)** button on each PC's screen (`smali/com/pcremote/app/WolClick.smali`,
  hooked in `MainActivity.showPc` after "Refresh status"). Sends a magic packet over the
  phone's Wi-Fi using the `wol` info (MAC + broadcast) the PC app (4.3+) puts in its status.

Build: `./build.sh <original PCRemote.apk> <keystore.p12> <password>`. The keystore is kept
out of this repository; all future versions must be signed with the same key.
