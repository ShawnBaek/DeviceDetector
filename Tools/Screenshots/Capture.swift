import DeviceDetector
import UIKit

// Shows the screen of Examples/CustomKeyboard in the state that capture.sh asks for:
// `note` or `amount`, and `light` or `dark`. It replaces App.swift of the example.
@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting session: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let arguments = ProcessInfo.processInfo.arguments

        // Records the real height of the keyboard, to compare it with the library's.
        NotificationCenter.default.addObserver(forName: UIResponder.keyboardDidShowNotification, object: nil, queue: .main) {
            let frame = $0.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect ?? .zero
            let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            try? "\(Int(frame.height)) \(Int(DeviceDetector.current.keyboardHeight()))"
                .write(to: documents.appendingPathComponent("height.txt"), atomically: true, encoding: .utf8)
        }

        let expense = ExpenseViewController()
        expense.loadViewIfNeeded()
        expense.isEnteringAmount = arguments.contains("amount")
        window = UIWindow(windowScene: scene)
        window?.overrideUserInterfaceStyle = arguments.contains("dark") ? .dark : .light
        window?.rootViewController = expense
        window?.makeKeyAndVisible()
    }
}
