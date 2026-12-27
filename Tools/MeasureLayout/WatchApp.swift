import SwiftUI
import WatchKit

/// Writes the size of the screen and the safe area of a plain view to Documents.
@main
struct MeasureApp: App {
    var body: some Scene {
        WindowGroup {
            GeometryReader { proxy in
                Color.black.task(id: proxy.safeAreaInsets.top) {
                    try? await Task.sleep(nanoseconds: 4_000_000_000)
                    if !Task.isCancelled { save(proxy.safeAreaInsets) }
                }
            }
        }
    }

    private func save(_ insets: EdgeInsets) {
        let device = WKInterfaceDevice.current()
        let result: [String: Any] = [
            "width": device.screenBounds.width, "height": device.screenBounds.height,
            "top": insets.top, "bottom": insets.bottom, "system": device.systemVersion,
            "identifier": ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "",
        ]
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("measure.json")
        try! JSONSerialization.data(withJSONObject: result, options: .sortedKeys)
            .write(to: url, options: .atomic)
    }
}
