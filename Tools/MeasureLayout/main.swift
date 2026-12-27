import UIKit

/// Shows each keyboard once and writes its height, with the window's safe area, to Documents.
final class ProbeViewController: UIViewController {
    private var lastHeight: CGFloat = 0
    private var result: [String: Any] = [:]

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        for name in [UIResponder.keyboardWillShowNotification, UIResponder.keyboardWillChangeFrameNotification] {
            NotificationCenter.default.addObserver(self, selector: #selector(keyboard), name: name, object: nil)
        }
        Task { @MainActor in await measure() }
    }

    @objc private func keyboard(_ note: Notification) {
        guard let frame = note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let screen = view.window?.windowScene?.screen else { return }
        let local = view.convert(frame, from: screen.coordinateSpace)
        lastHeight = max(0, view.bounds.maxY - local.minY)
    }

    /// Waits until the height is as expected and has not changed for 3 seconds, for up to 30 seconds.
    /// A fixed delay is not enough on a busy Mac, where a keyboard can appear late or in two steps.
    @MainActor private func settle(_ isExpected: (CGFloat) -> Bool) async {
        var previous = lastHeight
        var unchanged = 0
        for _ in 0..<120 where unchanged < 12 {
            try? await Task.sleep(nanoseconds: 250_000_000)
            unchanged = isExpected(lastHeight) && lastHeight == previous ? unchanged + 1 : 0
            previous = lastHeight
        }
    }

    @MainActor private func measure() async {
        try? await Task.sleep(nanoseconds: 2_000_000_000)
        let window = view.window!
        result["top"] = window.safeAreaInsets.top
        result["bottom"] = window.safeAreaInsets.bottom
        result["width"] = window.bounds.width
        result["height"] = window.bounds.height
        result["screenWidth"] = window.screen.bounds.width
        result["screenHeight"] = window.screen.bounds.height
        result["system"] = UIDevice.current.systemVersion
        result["identifier"] = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? ""
        for kind in ["default", "noSuggestions", "decimalPad"] {
            let field = UITextField(frame: CGRect(x: 20, y: 100, width: 200, height: 40))
            switch kind {
            case "noSuggestions":
                field.autocorrectionType = .no
                field.spellCheckingType = .no
            case "decimalPad": field.keyboardType = .decimalPad
            default: break
            }
            view.addSubview(field)
            lastHeight = 0
            field.becomeFirstResponder()
            await settle { $0 > 0 }
            result[kind] = lastHeight
            // The heights are for this keyboard: a Simulator otherwise takes the languages of the Mac.
            result["language"] = field.textInputMode?.primaryLanguage ?? ""
            field.resignFirstResponder()
            await settle { $0 == 0 }
            field.removeFromSuperview()
        }
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("measure.json")
        try! JSONSerialization.data(withJSONObject: result, options: .sortedKeys).write(to: url, options: .atomic)
    }
}

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        window = UIWindow(windowScene: scene)
        window?.backgroundColor = .white
        window?.rootViewController = ProbeViewController()
        window?.makeKeyAndVisible()
    }
}

final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting session: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))
