import DeviceDetector
import UIKit

/// A keyboard for amounts that is exactly as high as the system keyboard.
final class AmountPad: UIView {
    /// The text field that the keys type into.
    weak var field: UITextField?

    init() {
        let detector = DeviceDetector.current

        // 1. Take the height of the system keyboard, before it was ever on the screen.
        super.init(frame: CGRect(x: 0, y: 0, width: detector.screenSize.width, height: detector.keyboardHeight()))

        // 2. That height includes the safe area at the bottom, so keep the keys above it.
        let keys = makeKeys()
        keys.frame = bounds.inset(by: UIEdgeInsets(top: 12, left: 7, bottom: detector.safeArea.bottom, right: 7))
        keys.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(keys)
    }

    required init?(coder: NSCoder) {
        fatalError("AmountPad is not used in a storyboard")
    }

    private func makeKeys() -> UIView {
        let rows = [
            ["1", "2", "3"],
            ["4", "5", "6"],
            ["7", "8", "9"],
            ["00", "0", "⌫"],
        ]
        let pad = UIStackView(arrangedSubviews: rows.map { row in
            let stack = UIStackView(arrangedSubviews: row.map(makeKey))
            stack.distribution = .fillEqually
            stack.spacing = 7
            return stack
        })
        pad.axis = .vertical
        pad.distribution = .fillEqually
        pad.spacing = 7
        return pad
    }

    private func makeKey(_ title: String) -> UIButton {
        let key = UIButton(type: .system, primaryAction: UIAction(title: title) { [weak self] _ in
            if title == "⌫" {
                self?.field?.deleteBackward()
            } else {
                self?.field?.insertText(title)
            }
        })
        key.accessibilityLabel = title == "⌫" ? "Delete" : title
        key.titleLabel?.font = .systemFont(ofSize: 26)
        key.setTitleColor(.label, for: .normal)
        key.backgroundColor = UIColor { $0.userInterfaceStyle == .dark ? UIColor(white: 0.27, alpha: 1) : .white }
        key.layer.cornerRadius = 9
        return key
    }
}
