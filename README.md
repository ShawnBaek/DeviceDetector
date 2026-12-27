<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme-design/cover-dark.png">
  <img src="docs/readme-design/cover.png" width="936" alt="DeviceDetector">
</picture>

**Know the keyboard and safe area heights of every iPhone and iPad before they appear.**

The default keyboard and the top and bottom safe areas differ from model to model, and iOS only reports them once they are on the screen. DeviceDetector finds the model and gives you heights that were measured in advance. It works on a device and in Simulator.

<p><a href="#installation">Install</a> · <a href="#usage">Usage</a> · <a href="#measured-heights">Measured heights</a> · <a href="#supported-devices">Supported devices</a> · <a href="#sample">Sample</a></p>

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

For example, a picker that takes the keyboard's place can be as tall as the keyboard from the start.

```swift
textField.inputView = MyPickerView(height: DeviceDetector.current.keyboardHeight())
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
watch.screenSize
watch.safeArea.top  // the time is in this area
```

It has no keyboard height, because text input covers the whole screen. `keyboardHeight` does not compile in a watchOS app, and it is 0 for a watch model elsewhere.

### Keyboards on the screen

To keep a view above a keyboard that is already on the screen, use Apple's `keyboardLayoutGuide`. A third-party keyboard can have another height.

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
- iOS 13+ or watchOS 7+

## Installation

### Swift Package Manager

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/ShawnBaek/DeviceDetector.git", from: "1.0.4")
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
| `iPhonePlusSet` | iPhone 6/7/8 Plus |
| `iPhoneSafeAreaSet` | All notch and Dynamic Island devices |
| `iPadProSet` | All iPad Pro models (9.7", 10.5", 11", 12.9", 13") |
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

- Detect current device model (iPhone, iPad, iPod) by name and type
- Classify devices into groups: screen size, product line, Safe Area (notch / Dynamic Island)
- Works on both physical devices and simulators
- Heights of the keyboard and the safe area, measured in advance
- Reads the model identifier, so a Simulator can have any name

## Supported Devices

DeviceDetector supports the devices released in the last four years. Their heights are measured.

- **iPhone:** 18 Pro, 18 Pro Max, Duo, 17, 17 Pro, 17 Pro Max, 17e, Air, 16, 16 Plus, 16 Pro, 16 Pro Max, 16e, 15, 15 Plus, 15 Pro, 15 Pro Max
- **iPad:** iPad (A16), iPad mini (A17 Pro, A20 Pro), iPad Air 11-inch and 13-inch (M2, M3, M4), iPad Pro 11-inch and 13-inch (M4, M5)
- **Apple Watch:** Series 9, 10, 11 and 12, SE 3, Ultra 2, 3 and 4

### Older devices

Older devices are deprecated. DeviceDetector still recognizes them, back to iPhone 6S, iPad Air 2 and Apple Watch Series 3, but their heights are not measured. They get the heights of the supported device with the closest screen size, and `isMeasured` is `false`.

A device with a Home button has no close match, so its real keyboard and safe area are smaller than these heights.

## Measured heights

The heights come from a small app that shows each keyboard in Simulator and records its frame. They are in [`DeviceLayoutTable.swift`](Sources/DeviceDetector/DeviceLayoutTable.swift), one row for each model.

To measure a new model:

1. Add it to `DeviceModel.swift`, also to `supported`, and add its identifiers to `Device.plist`.
2. Measure it on a temporary Simulator, then write the table again.

```bash
Tools/MeasureLayout/measure.sh results com.apple.CoreSimulator.SimRuntime.iOS-27-2
Tools/MeasureLayout/measure.sh results com.apple.CoreSimulator.SimRuntime.watchOS-27-2
Tools/MeasureLayout/generate.py results
```

`measure.sh` creates its own Simulators and deletes them at the end. `generate.py` stops if a software keyboard did not appear or if two measurements of a model differ.

## Sample

These iOS 15.4 Simulator screenshots show how DeviceDetector identifies each model.

### iPhone

`isiPhone` returns `true` and `isiPad` returns `false`.

| iPhone 13 mini | iPhone SE (3rd generation) |
| :---: | :---: |
| <img width="255" alt="iPhone 13 mini — Notch detected" src="https://user-images.githubusercontent.com/12643700/168486335-7c5aa1b1-f74d-4905-8a41-0cb8cd84ce8b.png"> | <img width="255" alt="iPhone SE (3rd generation) — No notch detected" src="https://user-images.githubusercontent.com/12643700/168486341-21b1214c-63bb-4749-bcf4-c81108c3b3fa.png"> |

### iPad

`isiPhone` returns `false` and `isiPad` returns `true`.

| iPad Air (5th generation) | iPad Pro 12.9-inch (5th generation) |
| :---: | :---: |
| <img width="335" alt="iPad Air (5th generation) — iPad Pro check returns false" src="https://user-images.githubusercontent.com/12643700/168486396-d028e8f3-1698-4c54-9dc8-fbbd93a15af3.png"> | <img width="335" alt="iPad Pro 12.9-inch (5th generation) — iPad Pro check returns true" src="https://user-images.githubusercontent.com/12643700/168486399-5b476abb-41b0-49fb-9b67-2d7bfc7b8405.png"> |

## License

[MIT License](LICENSE).

## Author

Shawn Baek — [GitHub](https://github.com/ShawnBaek) · shawn@shawnbaek.com
