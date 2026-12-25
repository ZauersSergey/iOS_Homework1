//
//  AddWishCell.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 25.12.2026.
//

import UIKit

final class AddWishCell: UITableViewCell {
    private enum Constants {
        static let stackColor: UIColor = .clear
        static let padding: CGFloat = 16
        static let textFieldHeight: CGFloat = 44
        static let addWishButtonHeight: CGFloat = 44
        static let addWishButtonText: String = "Add"
        static let saveWishButtonText: String = "Save"
        static let textFieldPlaceholder: String = "Enter new wish..."
        static let textFieldHorizontalPadding: CGFloat = 12
    }
    
    private lazy var textField: UITextField = {
        let textField = UITextField().forAutoLayout()
        let paddingView = UIView(frame: CGRect(x: .zero, y: .zero, width: Constants.textFieldHorizontalPadding, height: .zero))
        
        textField.delegate = self
        textField.placeholder = Constants.textFieldPlaceholder
        textField.backgroundColor = .systemBackground
        textField.layer.cornerRadius = Constants.textFieldHeight / 2
        textField.leftView = paddingView
        textField.leftViewMode = .always
        textField.rightView = paddingView
        textField.rightViewMode = .always
        
        return textField
    }()
    
    private lazy var addButton: UIButton = {
        var config = if #available(iOS 26.0, *) {
            UIButton.Configuration.prominentGlass()
        } else {
            {
                var result = UIButton.Configuration.bordered()
                result.background.cornerRadius = Constants.addWishButtonHeight / 2
                return result
            }()
        }
        
        config.title = Constants.addWishButtonText
        config.baseForegroundColor = .systemPink
        config.baseBackgroundColor = .white
        
        let button = UIButton(configuration: config, primaryAction: addButtonAction).forAutoLayout()
        button.isEnabled = false
        
        return button
    }()
    
    private lazy var addButtonAction = UIAction { [weak self] _ in
        guard let self, let newWish = textField.text, !newWish.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        if let wishIdToEdit {
            editWish?(wishIdToEdit, newWish)
            
            self.wishIdToEdit = nil
            addButton.setTitle(Constants.addWishButtonText, for: .normal)
        } else {
            addWish?(newWish.trimmingCharacters(in: .whitespacesAndNewlines))
        }
        
        textField.text = ""
        addButton.isEnabled = false
    }
    
    private var wishIdToEdit: String?
    
    static let reuseId: String = "AddWishCell"
    
    var addWish: ((String) -> ())?
    var editWish: ((String, String) -> ())?
    
    // MARK: - Lifecycle
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(textField)
        contentView.addSubview(addButton)
        
        NSLayoutConstraint.activate([
            textField.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.padding),
            textField.bottomAnchor.constraint(equalTo: addButton.topAnchor, constant: -Constants.padding),
            textField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.padding),
            textField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.padding),
            textField.heightAnchor.constraint(equalToConstant: Constants.textFieldHeight),
            
            addButton.heightAnchor.constraint(equalToConstant: Constants.addWishButtonHeight),
            addButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.padding),
            addButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.padding),
            addButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.padding)
        ])
    }
    
    func beginEditing(_ wish: Wish) {
        textField.text = wish.text
        wishIdToEdit = wish.id
        addButton.setTitle(Constants.saveWishButtonText, for: .normal)
    }
}

extension AddWishCell: UITextFieldDelegate {
    func textFieldDidChangeSelection(_ textField: UITextField) {
        let newText = textField.text ?? ""
        
        addButton.isEnabled = !newText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
