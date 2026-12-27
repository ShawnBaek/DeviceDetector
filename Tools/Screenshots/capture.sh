#!/bin/bash
# Makes the pictures in the README from Examples/CustomKeyboard, on a temporary Simulator that it deletes.
# Needs Xcode with the iOS 27.2 Simulator, and Python with Pillow.
set -euo pipefail
cd "$(dirname "$0")/../.."
work=$(mktemp -d)
app="$work/Shot.app"
mkdir "$app"
sed -e 's/dev.local.measure/dev.local.shot/; s/>Measure</>Shot</g' Tools/MeasureLayout/Info.plist > "$app/Info.plist"
cp Sources/DeviceDetector/Resources/Device.plist "$app/"
compile() { xcrun -sdk iphonesimulator swiftc -swift-version 5 -parse-as-library -target "$(uname -m)-apple-ios15.0-simulator" "$@"; }
echo 'import Foundation
extension Bundle { static var module: Bundle { .main } }' > "$work/Bundle.swift"
compile -module-name DeviceDetector -emit-library -static -emit-module -emit-module-path "$work/DeviceDetector.swiftmodule" \
  Sources/DeviceDetector/*.swift "$work/Bundle.swift" -o "$work/libDeviceDetector.a"
compile -I "$work" -L "$work" -lDeviceDetector Examples/CustomKeyboard/CustomKeyboard/{AmountPad,ExpenseViewController}.swift \
  Tools/Screenshots/Capture.swift -o "$app/Shot"
codesign -s - -f "$app"
swiftc Tools/Screenshots/frame.swift -o "$work/frame"

id=$(xcrun simctl create dd-shot com.apple.CoreSimulator.SimDeviceType.iPhone-18-Pro com.apple.CoreSimulator.SimRuntime.iOS-27-2)
trap 'xcrun simctl shutdown "$id" 2>/dev/null; xcrun simctl delete "$id"; rm -rf "$work"' EXIT
xcrun simctl boot "$id"
xcrun simctl bootstatus "$id" > /dev/null
simulator() { xcrun simctl spawn "$id" defaults write "$@"; }
simulator com.apple.Preferences AutomaticMinimizationEnabled -bool NO
simulator com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true
simulator com.apple.Preferences DidShowContinuousPathIntroduction -bool true
simulator -g AppleLanguages -array en-US
simulator -g AppleLocale en_US
simulator -g AppleKeyboards -array 'en_US@sw=QWERTY;hw=Automatic'
xcrun simctl status_bar "$id" override --time 9:41 --batteryState discharging --batteryLevel 100 \
  --wifiBars 3 --cellularBars 4 --cellularMode active
xcrun simctl install "$id" "$app"
xcrun simctl launch "$id" dev.local.shot note light > /dev/null  # The first launch is slow.
sleep 8
height="$(xcrun simctl get_app_container "$id" dev.local.shot data)/Documents/height.txt"

for look in light dark; do
  for keyboard in note amount; do
    rm -f "$height"
    xcrun simctl launch --terminate-running-process "$id" dev.local.shot "$keyboard" "$look" > /dev/null
    sleep 6
    read -r real library < <(cat "$height"; echo)
    echo "$look, $keyboard: the keyboard is $real points high, the library says $library"
    [ "$real" = "$library" ]
    # A screenshot sometimes comes without the keyboard or the Dynamic Island. Take it again then.
    for attempt in 1 2 3 4 5 6; do
      xcrun simctl io "$id" screenshot "$work/$keyboard.png" 2> /dev/null
      python3 -c '
import sys
from PIL import Image
picture = Image.open(sys.argv[1]).convert("RGB")
page, keyboard, island = (picture.getpixel(point) for point in ((603, 1200), (603, 2570), (603, 100)))
sys.exit(page == keyboard or max(island) > 5)' "$work/$keyboard.png" && break
      [ "$attempt" != 6 ]
      sleep 2
    done
    "$work/frame" "iPhone 18 Pro" "$work/$keyboard.png" "$work/$keyboard-framed.png"
  done
  suffix=$([ "$look" = dark ] && echo -dark || true)
  python3 Tools/Screenshots/compose.py Tools/MeasureLayout/results/iPhone-18-Pro.json \
    "$work/note-framed.png" "$work/amount-framed.png" "$look" "docs/readme-design/custom-keyboard$suffix.png"
done
