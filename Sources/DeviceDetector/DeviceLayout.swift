import CoreGraphics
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

    /// The measured layout whose screen is closest in size.
    static func closest(to size: CGSize) -> DeviceLayout {
        func distance(_ layout: DeviceLayout) -> CGFloat {
            abs(layout.screenSize.width - size.width) + abs(layout.screenSize.height - size.height)
        }
        // The models are compared in a fixed order, so that a tie always has the same answer.
        return DeviceModel.supported.compactMap { measured[$0] }
            .min { distance($0) < distance($1) } ?? .zero
    }

    /// The portrait size of the screen that runs the app.
    static var currentScreenSize: CGSize? {
        #if os(watchOS)
        return WKInterfaceDevice.current().screenBounds.size
        #elseif canImport(UIKit)
        return UIScreen.main.fixedCoordinateSpace.bounds.size
        #else
        return nil
        #endif
    }
}
