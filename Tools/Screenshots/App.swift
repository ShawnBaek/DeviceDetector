import UIKit

// The example in the README: an amount pad that is exactly as high as the system keyboard.
// It is built together with the library's sources. See capture.sh.
extension Bundle { static var module: Bundle { .main } }

/// A custom keyboard with the height of the system keyboard.
final class AmountPad: UIView {
    var onKey: (String) -> Void = { _ in }

    init() {
        let detector = DeviceDetector.current
        super.init(frame: CGRect(x: 0, y: 0, width: detector.screenSize.width, height: detector.keyboardHeight()))

        let rows = [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"], ["00", "0", "⌫"]].map { keys -> UIStackView in
            let row = UIStackView(arrangedSubviews: keys.map(makeKey))
            row.spacing = 7
            row.distribution = .fillEqually
            return row
        }
        let pad = UIStackView(arrangedSubviews: rows)
        pad.axis = .vertical
        pad.spacing = 7
        pad.distribution = .fillEqually
        pad.frame = bounds.inset(by: UIEdgeInsets(top: 12, left: 7, bottom: detector.safeArea.bottom, right: 7))
        pad.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(pad)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func makeKey(_ title: String) -> UIView {
        let key = UIButton(type: .system, primaryAction: UIAction(title: title) { [weak self] _ in self?.onKey(title) })
        key.titleLabel?.font = .systemFont(ofSize: 26)
        key.setTitleColor(.label, for: .normal)
        key.backgroundColor = UIColor { $0.userInterfaceStyle == .dark ? UIColor(white: 0.27, alpha: 1) : .white }
        key.layer.cornerRadius = 9
        return key
    }
}

final class ExpenseViewController: UIViewController {
    private let field = UITextField()
    private let amountPad = AmountPad()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor { $0.userInterfaceStyle == .dark
            ? UIColor(red: 0.051, green: 0.067, blue: 0.09, alpha: 1) : .white }

        let title = label("New expense", .systemFont(ofSize: 17, weight: .semibold), .label)
        let amount = label("₩12,000", .systemFont(ofSize: 60, weight: .light), .label)
        let details = label("Dinner · Seoul", .systemFont(ofSize: 17), .secondaryLabel)
        let header = UIStackView(arrangedSubviews: [title, amount, details])
        header.axis = .vertical
        header.alignment = .center
        header.spacing = 10
        header.setCustomSpacing(96, after: title)

        let showsAmountPad = ProcessInfo.processInfo.arguments.contains("amount")
        field.text = showsAmountPad ? "12000" : "Bibimbap with friends"
        field.font = .systemFont(ofSize: 17)
        field.autocorrectionType = .no
        field.spellCheckingType = .no
        // `nil` is the system keyboard.
        field.inputView = showsAmountPad ? amountPad : nil
        amountPad.onKey = { [field] key in key == "⌫" ? field.deleteBackward() : field.insertText(key) }

        let icon = UIImageView(image: UIImage(systemName: showsAmountPad ? "keyboard" : "wonsign.circle"))
        icon.tintColor = UIColor(red: 0.80, green: 0.38, blue: 0.13, alpha: 1)
        icon.contentMode = .scaleAspectFit
        icon.setContentHuggingPriority(.required, for: .horizontal)
        let bar = UIStackView(arrangedSubviews: [field, icon])
        bar.isLayoutMarginsRelativeArrangement = true
        bar.layoutMargins = UIEdgeInsets(top: 0, left: 18, bottom: 0, right: 16)
        bar.backgroundColor = .secondarySystemBackground
        bar.layer.cornerRadius = 24

        for subview in [header, bar] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        // The bar has its place from the start. It does not follow the keyboard.
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 14),
            header.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            bar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            bar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            bar.heightAnchor.constraint(equalToConstant: 48),
            bar.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -DeviceDetector.current.keyboardHeight() - 12),
        ])

        // Records the real height, which capture.sh compares with the library's.
        NotificationCenter.default.addObserver(forName: UIResponder.keyboardDidShowNotification, object: nil, queue: .main) {
            let frame = $0.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect ?? .zero
            let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            try? "\(Int(frame.height)) \(Int(DeviceDetector.current.keyboardHeight()))"
                .write(to: documents.appendingPathComponent("height.txt"), atomically: true, encoding: .utf8)
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        field.becomeFirstResponder()
    }

    private func label(_ text: String, _ font: UIFont, _ color: UIColor) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = font
        label.textColor = color
        return label
    }
}

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        window = UIWindow(windowScene: scene)
        window?.overrideUserInterfaceStyle = ProcessInfo.processInfo.arguments.contains("dark") ? .dark : .light
        window?.rootViewController = ExpenseViewController()
        window?.makeKeyAndVisible()
    }
}

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting session: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}
