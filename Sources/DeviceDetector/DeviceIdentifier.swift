import Foundation
#if canImport(Android)
import Android
#endif

/// Finds the model name of a hardware identifier such as `iPhone19,2`.
enum DeviceIdentifier {
    private static let simulatorName = "Simulator"

    private static let names: [String: String] = {
        guard let url = Bundle.module.url(forResource: "Device", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let names = try? PropertyListDecoder().decode([String: String].self, from: data)
        else {
            return [:]
        }
        return names
    }()

    /// The model name of `identifier`.
    ///
    /// A Simulator reports the identifier of the model it simulates, so its own name, which people
    /// can change, does not matter.
    static func name(of identifier: String) -> String? {
        let name = names[identifier]
        #if canImport(UIKit)
        if name == simulatorName,
           let simulated = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] {
            return names[simulated]
        }
        #endif
        return name
    }

    /// The identifier of the device that runs the app.
    static var current: String {
        var systemInfo = utsname()
        uname(&systemInfo)
        return withUnsafeBytes(of: &systemInfo.machine) { bytes in
            String(decoding: bytes.prefix { $0 != 0 }, as: UTF8.self)
        }
    }
}
