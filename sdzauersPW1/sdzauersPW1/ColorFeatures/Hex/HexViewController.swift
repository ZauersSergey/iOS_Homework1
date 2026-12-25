//
//  HexViewController.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import UIKit

class HexViewController: UIViewController {
    private enum Constants {
        static let height: CGFloat = 44
        static let topPadding: CGFloat = 80
        static let horizontalPadding: CGFloat = 20
        static let textFieldCornerRadius: CGFloat = 20
        static let textFieldLeftViewWidth: CGFloat = 8
    }
    
    private var mainViewBackgroundColor: UIColor
    private let backgroundDidChange: (UIColor) -> Void
    
    private lazy var textField: UITextField = {
        let textField = UITextField().forAutoLayout()
        
        textField.text = mainViewBackgroundColor.hexString
        textField.leftView = UIView(frame: CGRect(x: .zero, y: .zero, width: Constants.textFieldLeftViewWidth, height: .zero))
        textField.leftViewMode = .always
        textField.rightView = submitButton
        textField.rightViewMode = .always
        textField.backgroundColor = .systemGray6
        textField.placeholder = "Enter hex..."
        textField.layer.cornerRadius = Constants.textFieldCornerRadius
        
        return textField
    }()
    
    private lazy var submitButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.setTitle("Apply  ", for: .normal)
        button.addAction(submitAction, for: .touchUpInside)
        
        return button
    }()
    
    private lazy var submitAction = UIAction { [weak self] _ in
        guard let self else { return }
        guard let text = textField.text, let color = UIColor(hex: text) else {
            showErrorAlert()
            return
        }
        
        backgroundDidChange(color)
        showSuccessAlert()
    }
    
    init(mainViewBackgroundColor: UIColor?, backgroundDidChange: @escaping (UIColor) -> Void) {
        self.mainViewBackgroundColor = mainViewBackgroundColor ?? .systemBackground
        self.backgroundDidChange = backgroundDidChange
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(textField)
        
        NSLayoutConstraint.activate([
            textField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.horizontalPadding),
            textField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.horizontalPadding),
            textField.topAnchor.constraint(equalTo: view.topAnchor, constant: Constants.topPadding),
            textField.heightAnchor.constraint(equalToConstant: Constants.height)
        ])
    }
    
    private func showErrorAlert() {
        let alert = UIAlertController(
            title: "Error",
            message: "Not valid hex",
            preferredStyle: .alert
        )
        
        let action = UIAlertAction(title: "Try another hex", style: .default)
        
        alert.addAction(action)
        present(alert, animated: true)
    }
    
    private func showSuccessAlert() {
        let alert = UIAlertController(
            title: "Success",
            message: "You applied hex",
            preferredStyle: .alert
        )
        
        let action = UIAlertAction(title: "OK", style: .default)
        
        alert.addAction(action)
        present(alert, animated: true)
    }
}
