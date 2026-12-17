#!/bin/sh
# Builds the iPA Store internal app for the iOS 6 firmware Retro6 runs.
# Run on macOS with Xcode command line tools.
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
OUTPUT="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
APP="$WORK/Payload/RetroBrowser.app"
mkdir -p "$APP"
clang -target armv7-apple-ios6.0 -marm -O2 -fno-objc-arc -fobjc-runtime=ios-6.0 -Wno-incompatible-sysroot \
    -isysroot /var/empty -c "$HERE/main.m" -o "$WORK/main.o"
clang -target armv7-apple-ios6.0 -Wno-incompatible-sysroot -isysroot /var/empty -nostdlib -Wl,-dead_strip \
    -o "$APP/RetroBrowser" "$WORK/main.o" "$HERE"/stubs/*.tbd
cp "$HERE/Info.plist" "$APP/Info.plist"
cp "$HERE/Icon.png" "$APP/Icon.png"
cp "$HERE/Icon@2x.png" "$APP/Icon@2x.png"
rm -f "$OUTPUT"
(cd "$WORK" && COPYFILE_DISABLE=1 zip -qrX "$OUTPUT" Payload)
echo "$OUTPUT"
