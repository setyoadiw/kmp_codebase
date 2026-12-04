#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
DEVICE="${1:-iPhone 17 Pro}"
BUNDLE_ID="orgIdentifier.iosApp"
DERIVED="$ROOT/build/ios"

cd "$ROOT/iosApp"

if [ ! -d Pods ]; then
  echo "▶ pod install"
  pod install
fi

echo "▶ Booting simulator: $DEVICE"
xcrun simctl boot "$DEVICE" 2>/dev/null || true
open -a Simulator

echo "▶ Building (Kotlin framework + Swift app)…"
xcodebuild \
  -workspace iosApp.xcworkspace \
  -scheme iosApp \
  -configuration Debug \
  -sdk iphonesimulator \
  -destination "platform=iOS Simulator,name=$DEVICE" \
  -derivedDataPath "$DERIVED" \
  build -quiet

APP="$DERIVED/Build/Products/Debug-iphonesimulator/iosApp.app"

echo "▶ Installing & launching"
xcrun simctl install booted "$APP"
xcrun simctl launch --console-pty booted "$BUNDLE_ID"
