<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme-design/cover-dark.png">
  <img src="docs/readme-design/cover.png" width="936" alt="DeviceDetector">
</picture>

**Find out which iPhone or iPad is running your app.**

Get the model name or check a whole device family in one call. It works on a device and in Simulator.

<p><a href="#installation">Install</a> · <a href="#usage">Usage</a> · <a href="#supported-devices">Supported devices</a> · <a href="#sample">Sample</a></p>

## Check the current device

Add the package and run this on an iPhone, an iPad or a simulator.

```swift
import DeviceDetector

let detector = DeviceDetector.current
print(detector.deviceName)
print(detector.isiPhone)
print(detector.isiPad)
```

Here’s what you should see on an iPhone 15 Pro.

```text
iPhone 15 Pro
true
false
```

The model name comes from a hardware identifier. For a family of devices, use a [device group](#device-groups). The mappings use identifiers from [The Apple Wiki](https://theapplewiki.com/wiki/).

## Requirements

- Swift 5.6+
- iOS 13+ or macOS 10.15+

In a macOS app, `DeviceDetector.current.device` is `.unrecognized`. Look up a model with a [custom identifier](#custom-identifier) instead.

## Installation

### Swift Package Manager

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/ShawnBaek/DeviceDetector.git", from: "1.1.0")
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

### Custom Identifier

```swift
let detector = DeviceDetector(id: "iPhone17,1")
detector?.deviceName  // "iPhone 16 Pro"
```

## Features

- Detect current device model (iPhone, iPad, iPod) by name and type
- Classify devices into groups: screen size, product line, Safe Area (notch / Dynamic Island)
- Works on both physical devices and simulators
- 125+ device mappings maintained via `Device.plist`
- 40 unit tests

## Supported Devices

### iPhone
iPhone 6S / 6S Plus, iPhone 7 / 7 Plus, iPhone 8 / 8 Plus, iPhone X, iPhone XS / XS Max, iPhone XR, iPhone 11 / 11 Pro / 11 Pro Max, iPhone SE (1st–3rd gen), iPhone 12 mini / 12 / 12 Pro / 12 Pro Max, iPhone 13 mini / 13 / 13 Pro / 13 Pro Max, iPhone 14 / 14 Plus / 14 Pro / 14 Pro Max, iPhone 15 / 15 Plus / 15 Pro / 15 Pro Max, iPhone 16 / 16 Plus / 16 Pro / 16 Pro Max / 16e, iPhone 17 / 17 Pro / 17 Pro Max, iPhone Air

### iPad
iPad (5th–11th gen), iPad mini (4th–7th gen), iPad Air 2 / Air 3rd–5th gen / Air 11-inch & 13-inch (M2, M3), iPad Pro 9.7" / 10.5" / 11" (1st–5th gen) / 12.9" (1st–6th gen) / 13"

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
