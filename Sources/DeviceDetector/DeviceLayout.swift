#if canImport(CoreGraphics)
import CoreGraphics
#else
import Foundation
#endif
#if os(watchOS)
import WatchKit
#elseif canImport(UIKit)
import UIKit
#endif

/// The heights of a model in portrait, in points. The keyboards of an Apple Watch are 0.
struct DeviceLayout: Equatable, Sendable {
    let screenSize: CGSize
    let keyboard: CGFloat
    let keyboardWithSuggestions: CGFloat
    let numberPad: CGFloat
    let safeArea: SafeArea

    static let zero = DeviceLayout(
        screenSize: .zero, keyboard: 0, keyboardWithSuggestions: 0, numberPad: 0,
        safeArea: SafeArea(top: 0, bottom: 0)
    )

    /// The measured layout whose screen is closest in size, or zero if there is none.
    ///
    /// An Apple Watch is only compared with other watches, so it never gets the heights of an iPhone.
    static func closest(to size: CGSize, isAppleWatch: Bool) -> DeviceLayout {
        func distance(_ layout: DeviceLayout) -> CGFloat {
            abs(layout.screenSize.width - size.width) + abs(layout.screenSize.height - size.height)
        }
        // The models are compared in a fixed order, so that a tie always has the same answer.
        return DeviceModel.supported
            .filter { DeviceOptionSet.appleWatchSet.contains($0.device) == isAppleWatch }
            .compactMap { measured[$0] }
            .min { distance($0) < distance($1) } ?? .zero
    }

    static var isRunningOnWatch: Bool {
        #if os(watchOS)
        return true
        #else
        return false
        #endif
    }

    /// The portrait size of the screen that runs the app, or `nil` on a platform without one, such as
    /// visionOS.
    static var currentScreenSize: CGSize? {
        #if os(watchOS)
        return WKInterfaceDevice.current().screenBounds.size
        #elseif canImport(UIKit) && !os(visionOS)
        return UIScreen.main.fixedCoordinateSpace.bounds.size
        #else
        return nil
        #endif
    }
}
