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

    @MainActor private func measure() async {
        try? await Task.sleep(nanoseconds: 2_000_000_000)
        let window = view.window!
        result["top"] = window.safeAreaInsets.top
        result["bottom"] = window.safeAreaInsets.bottom
        result["width"] = window.bounds.width
        result["height"] = window.bounds.height
        result["system"] = UIDevice.current.systemVersion
        result["identifier"] = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? ""
        for kind in ["default", "noSuggestions", "decimalPad", "inputView291"] {
            let field = UITextField(frame: CGRect(x: 20, y: 100, width: 200, height: 40))
            switch kind {
            case "noSuggestions":
                field.autocorrectionType = .no
                field.spellCheckingType = .no
            case "decimalPad": field.keyboardType = .decimalPad
            case "inputView291":
                field.inputView = UIView(frame: CGRect(x: 0, y: 0, width: 375, height: 291))
            default: break
            }
            view.addSubview(field)
            lastHeight = 0
            field.becomeFirstResponder()
            try? await Task.sleep(nanoseconds: 4_000_000_000)
            result[kind] = lastHeight
            field.resignFirstResponder()
            try? await Task.sleep(nanoseconds: 1_500_000_000)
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
