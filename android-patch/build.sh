#!/bin/bash
# Rebuilds the patched phone app from the disassembled code in smali/.
# The original Android source is lost, so the app is patched at the bytecode level.
#
#   ./build.sh <original PCRemote.apk> <keystore.p12> <keystore password>
#
# Needs Java and Maven. The keystore is NOT in this repository (keep it private):
# every update must be signed with the same key, or Android refuses to install it.
set -e
cd "$(dirname "$0")"
ORIG=$1; KEY=$2; PW=$3
mkdir -p build
[ -d build/lib ] || (cp tools-pom.xml build/pom.xml && cd build && mvn -q dependency:copy-dependencies -DoutputDirectory=lib)
java -cp "build/lib/*" org.jf.smali.Main a smali -o build/classes.dex --api 21
python3 -I pack.py "$ORIG" build/classes.dex build/unsigned.apk
javac -cp "build/lib/apksig-2.3.0.jar" -d build Sign.java
rm -f build/PCRemote.apk
java --add-exports java.base/sun.security.x509=ALL-UNNAMED --add-exports java.base/sun.security.pkcs=ALL-UNNAMED \
     --add-exports java.base/sun.security.util=ALL-UNNAMED -cp "build:build/lib/*" \
     Sign "$KEY" "$PW" pcremote build/unsigned.apk build/PCRemote.apk
echo "Done: build/PCRemote.apk"
