#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
APP="$ROOT/CallMuse.app"
CONTENTS="$APP/Contents"
MACOS="$CONTENTS/MacOS"
RES="$CONTENTS/Resources"
BUNDLE_ID="${BUNDLE_ID:-com.pybird.callmuse}"
SIGN_IDENTITY="${SIGN_IDENTITY:--}"

rm -rf "$APP"
mkdir -p "$MACOS" "$RES/parts"

cp "$ROOT/character/parts"/part_*.png "$RES/parts/"
cp "$ROOT/character/menubar.png" "$RES/"
cp "$ROOT/character/CallMuseIcon.icns" "$RES/"

cat > "$CONTENTS/Info.plist" << PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>CallMuse</string>
    <key>CFBundleIdentifier</key>
    <string>${BUNDLE_ID}</string>
    <key>CFBundleName</key>
    <string>CallMuse</string>
    <key>CFBundleDisplayName</key>
    <string>CallMuse</string>
    <key>CFBundleIconFile</key>
    <string>CallMuseIcon</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0.0</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>LSMinimumSystemVersion</key>
    <string>15.0</string>
    <key>LSUIElement</key>
    <false/>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSAppTransportSecurity</key>
    <dict>
        <key>NSAllowsArbitraryLoads</key>
        <true/>
    </dict>
    <key>NSScreenCaptureUsageDescription</key>
    <string>Listen to Meta Muse audio locally so your companion lip-syncs in real time during calls.</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>Listen locally for the "Hey Muse" wake word when Always-On Wake Word is enabled.</string>
    <key>NSSpeechRecognitionUsageDescription</key>
    <string>Recognize the "Hey Muse" wake word to start a hands-free Meta Muse voice call.</string>
</dict>
</plist>
PLIST

swiftc -O \
    -framework AppKit \
    -framework QuartzCore \
    -framework CoreAudio \
    -framework ScreenCaptureKit \
    -framework AVFoundation \
    -framework Speech \
    -framework CoreMedia \
    -framework Network \
    "$ROOT/core/Config.swift" \
    "$ROOT/core/VoiceMonitor.swift" \
    "$ROOT/core/WakeWordListener.swift" \
    "$ROOT/core/FleetSync.swift" \
    "$ROOT/character/StageRenderer.swift" \
    "$ROOT/core/AppDelegate.swift" \
    "$ROOT/core/main.swift" \
    -o "$MACOS/CallMuse"

codesign --force --deep --sign "$SIGN_IDENTITY" "$APP"
echo "Built & signed: $APP"
