//
//  DeviceDetector.swift
//  DeviceDetector
//
//  Created by BaekSungwook on 5/14/22.
//  Copyright © 2022 BaekSungwook. All rights reserved.
//
#if canImport(CoreGraphics)
import CoreGraphics
#else
import Foundation
#endif

/// The model that runs the app, with the heights of its keyboard and safe area.
///
/// The heights were measured in advance, so they are known before a window or a keyboard is on the
/// screen. They are in points, for portrait. For iPhone Duo they are the heights of the folded device.
///
/// ```swift
/// let detector = DeviceDetector.current
/// detector.keyboardHeight()
/// detector.safeArea.bottom
/// ```
public final class DeviceDetector: Sendable {
    /// The device, or the simulated device, that runs the app.
    ///
    /// Use it on the main thread the first time. For a model that this version does not know, it reads
    /// the size of the screen from UIKit.
    public static let current = DeviceDetector(identifier: DeviceIdentifier.current)

    /// The exact model, or `nil` if this version of DeviceDetector does not know it yet.
    public let model: DeviceModel?
    /// The device, or the group of devices, to compare with sets such as `.iPhoneSESet`.
    public let device: DeviceOptionSet
    /// The name of the model, such as `iPhone 18 Pro`.
    public let deviceName: String
    public let isiPad: Bool
    public let isiPhone: Bool
    public let isAppleWatch: Bool
    /// Whether the model is an iPhone with a notch or a Dynamic Island.
    public let hasSafeArea: Bool
    /// The size of the screen in portrait, in points. It is zero if it was not measured and there is
    /// no screen of that model to read it from.
    public let screenSize: CGSize
    /// The safe area of the screen, without any bars. On Apple Watch the top holds the time.
    public let safeArea: SafeArea
    /// Whether the heights were measured on this model.
    ///
    /// If `false`, they are the heights of the measured model with the closest screen size. An Apple
    /// Watch gets the safe area of the closest watch.
    public let isMeasured: Bool

    private let layout: DeviceLayout

    /// The heights of any model, for example in a preview or a test.
    public convenience init(_ model: DeviceModel) {
        self.init(model: model, name: model.rawValue, isCurrent: false)
    }

    @available(*, deprecated, message: "Use DeviceDetector(_:) with a DeviceModel, such as DeviceDetector(.iPhone18Pro)")
    public convenience init?(id identifier: String) {
        self.init(identifier: identifier)
    }

    convenience init(identifier: String) {
        let name = DeviceIdentifier.name(of: identifier) ?? ""
        self.init(
            model: DeviceModel(rawValue: name), name: name,
            isCurrent: identifier == DeviceIdentifier.current
        )
    }

    private init(model: DeviceModel?, name: String, isCurrent: Bool) {
        self.model = model
        deviceName = name
        device = model?.device ?? .unrecognized
        isiPad = device.isSubset(of: .iPadSet)
        isiPhone = device.isSubset(of: .iPhoneSet)
        isAppleWatch = device.isSubset(of: .appleWatchSet)
        hasSafeArea = device.isSubset(of: .iPhoneSafeAreaSet)

        if let measured = model.flatMap({ DeviceLayout.measured[$0] }) {
            layout = measured
            screenSize = measured.screenSize
            isMeasured = true
        }
        else {
            let size = model?.olderModel.map { CGSize(width: $0.width, height: $0.height) }
                // The screen of this device says nothing about another known model.
                ?? (model == nil || isCurrent ? DeviceLayout.currentScreenSize : nil)
            layout = size.map { [isAppleWatch] in
                DeviceLayout.closest(to: $0, isAppleWatch: isAppleWatch || DeviceLayout.isRunningOnWatch)
            } ?? .zero
            screenSize = size ?? .zero
            isMeasured = false
        }
        safeArea = layout.safeArea
    }

    /// The height of a system keyboard, from the bottom edge of the screen. It includes the bottom
    /// safe area.
    ///
    /// Apple Watch has no keyboard at the bottom of the screen: its text input covers the whole
    /// screen. So an app on watchOS cannot call this, and elsewhere it is 0 for a watch model.
    @available(watchOS, unavailable, message: "Text input covers the whole screen on Apple Watch")
    public func keyboardHeight(_ keyboard: Keyboard = .standard) -> CGFloat {
        switch keyboard {
        case .standard: return layout.keyboard
        case .withSuggestions: return layout.keyboardWithSuggestions
        case .numberPad: return layout.numberPad
        }
    }
}

/// A kind of system keyboard.
public enum Keyboard: CaseIterable, Sendable {
    /// The default keyboard without the row of suggested words.
    case standard
    /// The default keyboard with the row of suggested words.
    case withSuggestions
    /// The number pad and the decimal pad.
    case numberPad
}

/// The heights at the top and the bottom of the screen that system elements cover.
public struct SafeArea: Equatable, Sendable {
    public let top: CGFloat
    public let bottom: CGFloat

    public init(top: CGFloat, bottom: CGFloat) {
        self.top = top
        self.bottom = bottom
    }
}
