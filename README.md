<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme-design/cover-dark.png">
  <img src="docs/readme-design/cover.png" width="936" alt="DeviceDetector">
</picture>

**Know the keyboard and safe area heights of an iPhone, iPad or Apple Watch before they appear.**

The default keyboard and the top and bottom safe areas of iPhone and iPad differ from model to model, and iOS only reports them once they are on the screen. DeviceDetector finds the model and gives you heights that were measured in advance. It works on a device and in Simulator.

<p><a href="#installation">Install</a> · <a href="#example-your-own-keyboard">Example</a> · <a href="#when-to-use-it">When to use it</a> · <a href="#usage">Usage</a> · <a href="#measured-heights">Measured heights</a> · <a href="#supported-devices">Supported devices</a></p>

## Get the heights

```swift
import DeviceDetector

let detector = DeviceDetector.current  // iPhone 18 Pro

detector.keyboardHeight()                  // 301
detector.keyboardHeight(.withSuggestions)  // 328, with the row of suggested words
detector.keyboardHeight(.numberPad)        // 302

detector.safeArea.top                      // 62
detector.safeArea.bottom                   // 34
```

Ask for any other model in a preview or a test. `DeviceModel` is an enum, so Xcode completes the name and checks it.

```swift
DeviceDetector(.iPhone17Pro).keyboardHeight()
```

The heights are in points, for portrait and the default display size. A keyboard height starts at the bottom edge of the screen, so it includes the bottom safe area.

If a model has not been measured, you get the heights of the model with the closest screen size and `isMeasured` is `false`. See [Measured heights](#measured-heights).

### Apple Watch

A watch has a model, a screen size and a safe area:

```swift
let watch = DeviceDetector(.appleWatchUltra4)
watch.isAppleWatch  // true
watch.screenSize    // 211 x 257
watch.safeArea.top  // 56.5, the time is in this area
```

It has no keyboard height, because text input covers the whole screen. `keyboardHeight` does not compile in a watchOS app, and it is 0 for a watch model elsewhere.

### iPhone Duo

The heights are those of the folded iPhone Duo. Unfolded, its keyboard is lower. Its status bar is at the side, so the safe area at the top is 0.

| iPhone Duo | Screen | Keyboard | With suggestions | Number pad | Safe area top / bottom |
|---|---|---|---|---|---|
| Folded | 466 x 678 | 265 | 304 | 269 | 0 / 34 |
| Unfolded, in landscape | 951 x 669 | 227 | 264 | 220 | 0 / 34 |

### Keyboards on the screen

To keep a view above a keyboard that is already on the screen, use Apple's `keyboardLayoutGuide`. A third-party keyboard can have another height.

## Example: your own keyboard

An amount pad that is as high as the system keyboard. When you switch between them, the text field stays in its place.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme-design/custom-keyboard-dark.png">
  <img src="docs/readme-design/custom-keyboard.png" width="936" alt="An expense screen on iPhone 18 Pro, with the system keyboard and with an amount pad. Both are 301 points high and the text field is in the same place.">
</picture>

```swift
final class AmountPad: UIView {
    init() {
        let detector = DeviceDetector.current
        super.init(frame: CGRect(x: 0, y: 0, width: detector.screenSize.width, height: detector.keyboardHeight()))
        // Add the keys, and keep the bottom `detector.safeArea.bottom` points free.
    }

    required init?(coder: NSCoder) { fatalError() }
}

textField.inputView = AmountPad()  // Your keyboard
textField.inputView = nil          // The system keyboard
textField.reloadInputViews()       // Switches while the field is active
```

These are screenshots from the iOS 27.2 Simulator. On both, the height that iOS reported for the keyboard was the height from DeviceDetector, 301.

**Try it:** open [`Examples/CustomKeyboard/CustomKeyboard.xcodeproj`](Examples/CustomKeyboard) in Xcode and run it on an iPhone Simulator. Tap the button at the end of the text field to switch the keyboard. The keyboard is in [`AmountPad.swift`](Examples/CustomKeyboard/CustomKeyboard/AmountPad.swift) and the screen in [`ExpenseViewController.swift`](Examples/CustomKeyboard/CustomKeyboard/ExpenseViewController.swift). If no keyboard appears, turn off **I/O > Keyboard > Connect Hardware Keyboard** in Simulator.

## When to use it

There is no simple rule for these heights. iPhone 17e and iPhone 18 Pro have the same keyboard height, 301, but the safe area at the top is 47 on one and 62 on the other.

Use DeviceDetector for:

- **Chat:** switch between the keyboard and a panel of emoji, stickers or photos of the same height.
- **Custom input:** give an amount pad or a date picker in `inputView` the height of the keyboard.
- **Screens that open with the keyboard:** lay out a sign-in, search or passcode screen before the keyboard appears.
- **Previews and tests:** check a layout for many models without showing a keyboard.

Do not use it for landscape, Display Zoom, third-party keyboards or a [keyboard that is already on the screen](#keyboards-on-the-screen).

## Apps that use it

- [travelcrumb - Travel budget](https://apps.apple.com/us/app/travelcrumb-travel-budget/id1330194842), a travel and expense journal for iPhone and iPad, adapts its layouts to the device with DeviceDetector.

## Check the current device

```swift
let detector = DeviceDetector.current
detector.deviceName  // "iPhone 17 Pro"
detector.isiPhone    // true
detector.isiPad      // false
```

The model name comes from a hardware identifier. For a family of devices, use a [device group](#device-groups). The mappings use identifiers from Xcode and [The Apple Wiki](https://theapplewiki.com/wiki/).

## Requirements

- Swift 5.6+
- iOS 13+, watchOS 7+ or macOS 10.15+. The package also builds for tvOS, visionOS, Linux, Android and Wasm. Outside iOS and watchOS, ask for a model: `current` finds no iPhone, iPad or Apple Watch there.

## Installation

### Swift Package Manager

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/ShawnBaek/DeviceDetector.git", from: "1.2.1")
]
```

Or in Xcode: **File > Add Package Dependencies** and enter:

```
https://github.com/ShawnBaek/DeviceDetector.git
```

## Usage

### Basic Detection

The [first example](#check-the-current-device) prints the name and family. Use `DeviceDetector.current.hasSafeArea` to check the safe area classification.

### Device Groups

Uses `OptionSet` for flexible device group checks:

| Group | Includes |
|---|---|
| `iPhoneSet` | All iPhone models |
| `iPadSet` | All iPad models |
| `iPhoneSESet` | iPhone SE 1st, 2nd, 3rd generation |
| `iPhonePlusSet` | iPhone 6S/7/8 Plus |
| `iPhoneSafeAreaSet` | All notch and Dynamic Island devices |
| `iPadProSet` | All iPad Pro models (9.7", 10.5", 11", 12.9", 13") |
| `appleWatchSet` | All Apple Watch models |
| `iPhone4inchSet` | 4-inch screen devices |
| `iPhone4_7inchSet` | 4.7-inch screen devices |

```swift
import DeviceDetector

// Check specific device families
DeviceDetector.current.device.isSubset(of: .iPhoneSESet)      // SE 1st, 2nd, 3rd gen
DeviceDetector.current.device.isSubset(of: .iPadProSet)        // All iPad Pro models
DeviceDetector.current.device.isSubset(of: .iPhoneSafeAreaSet) // Notch & Dynamic Island
```

## Features

- Detect current device model (iPhone, iPad, Apple Watch, iPod touch) by name and type
- Classify devices into groups: screen size, product line, Safe Area (notch / Dynamic Island)
- Works on both physical devices and simulators
- Heights of the keyboard and the safe area, measured in advance
- Reads the model identifier, so a Simulator can have any name

## Supported Devices

DeviceDetector supports the devices released in the last four years. The heights of every device in this list are measured.

- **iPhone:** 18 Pro, 18 Pro Max, Duo, 17, 17 Pro, 17 Pro Max, 17e, Air, 16, 16 Plus, 16 Pro, 16 Pro Max, 16e, 15, 15 Plus, 15 Pro, 15 Pro Max
- **iPad:** iPad (A16), iPad mini (A17 Pro, A20 Pro), iPad Air 11-inch and 13-inch (M2, M3, M4), iPad Pro 11-inch and 13-inch (M4, M5)
- **Apple Watch:** Series 9, 10, 11 and 12, SE 3, Ultra 2, 3 and 4

### Older devices

Older devices are deprecated. DeviceDetector still recognizes them, back to iPhone 6S, iPad Air 2 and Apple Watch Series 3, but their heights are not measured. They get the heights of the supported device with the closest screen size, and `isMeasured` is `false`.

A device with a Home button has no close match, so its real keyboard is smaller than the height returned. An iPhone with a Home button can get the safe area of iPhone Duo, which is 0 at the top although the phone has a status bar there.

## Measured heights

The heights were measured on iOS 27.2 and watchOS 27.3, and iPhone Duo on iOS 27.3. They come from a small app that shows each keyboard in Simulator, waits until its height no longer changes and records its frame. They are in [`DeviceLayoutTable.swift`](Sources/DeviceDetector/DeviceLayoutTable.swift), one row for each model.

To measure a new model:

1. Add it to `DeviceModel.swift`, also to `supported`, and add its identifiers to `Device.plist`.
2. Measure it on a temporary Simulator, then write the table again.

```bash
# Replace the last part with the end of the new model's identifier in `xcrun simctl list devicetypes`.
Tools/MeasureLayout/measure.sh Tools/MeasureLayout/results com.apple.CoreSimulator.SimRuntime.iOS-27-2 'iPhone-18-Pro$'
Tools/MeasureLayout/generate.py Tools/MeasureLayout/results
```

`generate.py` replaces the whole table, from the results of every model in that folder. `measure.sh` skips a model that already has a result there, so delete its file to measure it again. It uses the US English keyboard, on its own Simulators, and deletes them at the end. `generate.py` stops if a software keyboard did not appear or if two measurements of a model differ.

## License

[MIT License](LICENSE).

## Author

Shawn Baek — [GitHub](https://github.com/ShawnBaek) · shawn@shawnbaek.com
