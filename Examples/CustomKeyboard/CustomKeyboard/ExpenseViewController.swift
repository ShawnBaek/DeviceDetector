import DeviceDetector
import UIKit

/// An expense with a note and an amount. One text field edits both: the note with the system keyboard,
/// the amount with the `AmountPad`. The field does not move when the keyboard changes.
final class ExpenseViewController: UIViewController {
    /// Switches between the two keyboards.
    var isEnteringAmount = false {
        didSet { updateKeyboard() }
    }

    private var note = "Bibimbap with friends"
    private var amount = 12_000

    private let amountLabel = UILabel()
    private let field = UITextField()
    private let switchButton = UIButton(type: .system)
    private let amountPad = AmountPad()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor { $0.userInterfaceStyle == .dark
            ? UIColor(red: 0.051, green: 0.067, blue: 0.09, alpha: 1) : .white }

        amountPad.field = field
        // Without the row of suggested words. With it, use `keyboardHeight(.withSuggestions)`.
        field.autocorrectionType = .no
        field.spellCheckingType = .no
        field.addAction(UIAction { [weak self] _ in self?.textDidChange() }, for: .editingChanged)
        switchButton.addAction(UIAction { [weak self] _ in self?.isEnteringAmount.toggle() }, for: .touchUpInside)

        layOut()
        updateKeyboard()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        field.becomeFirstResponder()
    }

    private func updateKeyboard() {
        field.inputView = isEnteringAmount ? amountPad : nil  // `nil` is the system keyboard.
        field.reloadInputViews()

        field.text = isEnteringAmount ? String(amount) : note
        switchButton.setImage(UIImage(systemName: isEnteringAmount ? "keyboard" : "wonsign.circle"), for: .normal)
        switchButton.accessibilityLabel = isEnteringAmount ? "Enter the note" : "Enter the amount"
        updateAmountLabel()
    }

    private func textDidChange() {
        let text = field.text ?? ""
        if isEnteringAmount {
            amount = Int(text.prefix(9)) ?? 0
            field.text = amount == 0 ? "" : String(amount)
            updateAmountLabel()
        } else {
            note = text
        }
    }

    private func updateAmountLabel() {
        amountLabel.text = "₩" + NumberFormatter.localizedString(from: amount as NSNumber, number: .decimal)
    }

    private func layOut() {
        let titleLabel = UILabel()
        titleLabel.text = "New expense"
        titleLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        amountLabel.font = .systemFont(ofSize: 60, weight: .light)
        amountLabel.adjustsFontSizeToFitWidth = true
        let detailsLabel = UILabel()
        detailsLabel.text = "Dinner · Seoul"
        detailsLabel.textColor = .secondaryLabel

        let header = UIStackView(arrangedSubviews: [titleLabel, amountLabel, detailsLabel])
        header.axis = .vertical
        header.alignment = .center
        header.spacing = 10
        header.setCustomSpacing(96, after: titleLabel)

        field.font = .systemFont(ofSize: 17)
        switchButton.tintColor = UIColor(red: 0.80, green: 0.38, blue: 0.13, alpha: 1)
        switchButton.setContentHuggingPriority(.required, for: .horizontal)
        let bar = UIStackView(arrangedSubviews: [field, switchButton])
        bar.isLayoutMarginsRelativeArrangement = true
        bar.layoutMargins = UIEdgeInsets(top: 0, left: 18, bottom: 0, right: 16)
        bar.backgroundColor = .secondarySystemBackground
        bar.layer.cornerRadius = 24

        for subview in [header, bar] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        // The bar is above the keyboard from the start. It does not wait for the keyboard and does not follow it.
        let keyboardHeight = DeviceDetector.current.keyboardHeight()
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 14),
            header.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            header.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -40),
            bar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            bar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            bar.heightAnchor.constraint(equalToConstant: 48),
            bar.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -keyboardHeight - 12),
        ])
    }
}
