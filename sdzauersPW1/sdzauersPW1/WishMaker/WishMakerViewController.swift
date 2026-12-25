//
//  WishMakerViewController.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import UIKit

final class WishMakerViewController: UIViewController {
    private enum Constants {
        static let title: String = "WishMaker"
        static let titleFontSize: CGFloat = 32
        static let subtitle: String = "Make wishes come true!"
        static let customSlidersTitle: String = "Custom Sliders"
        static let hexTitle: String = "Hex"
        static let colorPickerTitle: String = "Color Picker"
        static let randomTitle: String = "Random"
        static let successAlertTitle: String = "Success"
        static let successAlertSubitle: String = "You applied random color"
        static let successAlertMoreButtonTitle: String = "One more"
        static let successAlertCloseButtonTitle: String = "Close"
        static let subtitleFontSize: CGFloat = 20
        static let stackViewLeadingAnchorConstant: CGFloat = 20
        static let titleLabelTopAnchorConstant: CGFloat = 30
        static let stackViewBottomAnchorConstant: CGFloat = -40
        static let stackViewCornerRadius: CGFloat = 20
        static let slidersSheetHeight: CGFloat = 264
        static let hexSheetHeight: CGFloat = 180
        static let sheetCornerRadius: CGFloat = 32
        static let addWishButtonHeight: CGFloat = 64
        static let addWishButtonBottomPadding: CGFloat = 44
        static let addWishButtonHorizontalPadding: CGFloat = 44
        static let addWishButtonText: String = "My Wishes"
        static let one: CGFloat = 1
    }
    
    private var titleLabel: UILabel = {
        let label = UILabel().forAutoLayout()
        
        label.text = Constants.title
        label.textColor = .label
        label.font = UIFont.systemFont(ofSize: Constants.titleFontSize, weight: .bold)
        label.textAlignment = .center
        
        return label
    }()
    
    private var subtitleLabel: UILabel = {
        let label = UILabel().forAutoLayout()
        
        label.text = Constants.subtitle
        label.textColor = .secondaryLabel
        label.font = UIFont.systemFont(ofSize: Constants.subtitleFontSize, weight: .semibold)
        label.textAlignment = .center
        
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureUI()
    }
    
    private func configureUI() {
        view.backgroundColor = .systemPink
        
        configureTitle()
        configureSubtitle()
        configureNavigationBarMenu()
        configureAddWishButton()
    }
    
    private func configureNavigationBarMenu() {
        let slidersAction = UIAction(title: Constants.customSlidersTitle, image: UIImage(systemName: "slider.horizontal.3")) { [weak self] _ in
            self?.presentSliders()
        }

        let hexAction = UIAction(title: Constants.hexTitle, image: UIImage(systemName: "circle.hexagongrid.fill")) { [weak self] _ in
            self?.presentHex()
        }

        let colorPickerAction = UIAction(title: Constants.colorPickerTitle, image: UIImage(systemName: "gearshape.2")) { [weak self] _ in
            self?.presentColorPicker()
        }
        
        let randomAction = UIAction(title: Constants.randomTitle, image: UIImage(systemName: "questionmark.circle.fill")) { [weak self] _ in
            self?.view.backgroundColor = UIColor.random
            self?.showRandomAlert()
        }
        
        let menu = UIMenu(title: "", children: [slidersAction, hexAction, colorPickerAction, randomAction])

        let barButton = UIBarButtonItem(
            image: UIImage(systemName: "gear"),
            menu: menu
        )

        navigationItem.rightBarButtonItem = barButton
    }
    
    private func showRandomAlert() {
        let alert = UIAlertController(
            title: Constants.successAlertTitle,
            message: Constants.successAlertSubitle,
            preferredStyle: .alert
        )
        
        let oneMoreAction = UIAlertAction(title: Constants.successAlertMoreButtonTitle, style: .default) { [weak self] _ in
            self?.view.backgroundColor = UIColor.random
            self?.showRandomAlert()
        }
        
        let cancelAction = UIAlertAction(title: Constants.successAlertCloseButtonTitle, style: .cancel)
        
        alert.addAction(oneMoreAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }

    private func configureTitle() {
        view.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: Constants.titleLabelTopAnchorConstant
            )
        ])
    }
    
    private func configureSubtitle() {
        view.addSubview(subtitleLabel)
        
        NSLayoutConstraint.activate([
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor)
        ])
    }
    
    private func configureAddWishButton() {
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
        
        let addWishButton: UIButton = UIButton(configuration: config, primaryAction: UIAction { [weak self]_ in
            guard let self else { return }
            
            let navigationVC = UINavigationController(rootViewController: WishStoringViewController())
            present(navigationVC, animated: true)
        }).forAutoLayout()
        
        view.addSubview(addWishButton)
        
        NSLayoutConstraint.activate([
            addWishButton.heightAnchor.constraint(equalToConstant: Constants.addWishButtonHeight),
            addWishButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -Constants.addWishButtonBottomPadding),
            addWishButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.addWishButtonHorizontalPadding),
            addWishButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.addWishButtonHorizontalPadding)
        ])
    }
    
    private func presentSliders() {
        let slidersViewController = SlidersViewController(
            mainViewBackgroundColor: view.backgroundColor,
            backgroundDidChange: { [weak self] newBackgroundColor in
                guard let self else { return }
                view.backgroundColor = newBackgroundColor
            }
        )
        
        slidersViewController.navigationItem.title = Constants.customSlidersTitle
        slidersViewController.navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .close,
            primaryAction: UIAction { [weak self] _ in
                self?.dismiss(animated: true)
            }
        )
        
        let navigationVC = UINavigationController(rootViewController: slidersViewController)
        guard let sheet = navigationVC.sheetPresentationController else { return }
        
        sheet.detents = [.custom(identifier: .medium, resolver: { _ in Constants.slidersSheetHeight })]
        sheet.prefersGrabberVisible = true
        sheet.preferredCornerRadius = Constants.sheetCornerRadius
        
        present(navigationVC, animated: true)
    }
    
    private func presentHex() {
        let hexViewController = HexViewController(
            mainViewBackgroundColor: view.backgroundColor,
            backgroundDidChange: { [weak self] newBackgroundColor in
                guard let self else { return }
                view.backgroundColor = newBackgroundColor
            }
        )
        
        hexViewController.navigationItem.title = Constants.hexTitle
        hexViewController.navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .close,
            primaryAction: UIAction { [weak self] _ in
                self?.dismiss(animated: true)
            }
        )
        
        let navigationVC = UINavigationController(rootViewController: hexViewController)
        
        guard let sheet = navigationVC.sheetPresentationController else { return }
        sheet.detents = [.custom(identifier: .medium, resolver: { _ in Constants.hexSheetHeight })]
        sheet.prefersGrabberVisible = true
        sheet.preferredCornerRadius = Constants.sheetCornerRadius
        
        present(navigationVC, animated: true)
    }
    
    private func presentColorPicker() {
        let colorPickerViewController = UIColorPickerViewController()
        
        colorPickerViewController.selectedColor = view.backgroundColor ?? .systemBackground
        colorPickerViewController.delegate = self
        
        guard let sheet = colorPickerViewController.sheetPresentationController else { return }
        
        sheet.detents = [.medium()]
        sheet.prefersGrabberVisible = true
        sheet.preferredCornerRadius = Constants.sheetCornerRadius
        
        present(colorPickerViewController, animated: true)
    }
}

extension WishMakerViewController: UIColorPickerViewControllerDelegate {
    func colorPickerViewController(_ viewController: UIColorPickerViewController, didSelect color: UIColor, continuously: Bool) {
        view.backgroundColor = color
    }
}
