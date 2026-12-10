//
//  SlidersViewController.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import UIKit

private enum Constants {
    static let stackViewCornerRadius: CGFloat = 20
    static let verticalPadding: CGFloat = 44
    static let one: CGFloat = 1
}

final class SlidersViewController: UIViewController {
    private var mainViewBackgroundColor: UIColor
    private let backgroundDidChange: (UIColor) -> Void
    
    init(mainViewBackgroundColor: UIColor?, backgroundDidChange: @escaping (UIColor) -> Void) {
        self.mainViewBackgroundColor = mainViewBackgroundColor ?? .systemBackground
        self.backgroundDidChange = backgroundDidChange
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        configure()
    }

    private func configure() {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        view.addSubview(stack)
        stack.layer.cornerRadius = Constants.stackViewCornerRadius
        stack.clipsToBounds = true
        
        let backgroundRgb = mainViewBackgroundColor.rgb
        let sliderRed = CustomSlider(.red, initialValue: Float(backgroundRgb?.red ?? .zero))
        let sliderGreen = CustomSlider(.green, initialValue: Float(backgroundRgb?.green ?? .zero))
        let sliderBlue = CustomSlider(.blue, initialValue: Float(backgroundRgb?.blue ?? .zero))
        
        [sliderRed, sliderGreen, sliderBlue].forEach(stack.addArrangedSubview)
        
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: Constants.verticalPadding),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -Constants.verticalPadding)
        ])
        
        handleValueChanged(on: sliderRed)
        handleValueChanged(on: sliderGreen)
        handleValueChanged(on: sliderBlue)
    }

    private func handleValueChanged(on slider: CustomSlider) {
        slider.valueChanged = { [weak self] value in
            guard let self, let rgb = mainViewBackgroundColor.rgb else { return }
            
            mainViewBackgroundColor = switch slider.getColorComponent {
            case .red:
                UIColor(
                    red: value,
                    green: rgb.green,
                    blue: rgb.blue,
                    alpha: Constants.one
                )
            case .green:
                UIColor(
                    red: rgb.red,
                    green: value,
                    blue: rgb.blue,
                    alpha: Constants.one
                )
            case .blue:
                UIColor(
                    red: rgb.red,
                    green: rgb.green,
                    blue: value,
                    alpha: Constants.one
                )
            }
            
            backgroundDidChange(mainViewBackgroundColor)
        }
    }
}
