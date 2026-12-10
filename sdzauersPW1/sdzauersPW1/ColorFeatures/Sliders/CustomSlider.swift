//
//  CustomSlider.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import UIKit

final class CustomSlider: UIView {
    private enum Constants {
        static let verticalAnchorConstant: CGFloat = 10
        static let leadingAnchorConstant: CGFloat = 20
    }
    
    private var slider = UISlider()
    private var titleView = UILabel()
    private var colorComponent: ColorComponent
    var valueChanged: ((Double) -> Void)?

    init(
        _ colorComponent: ColorComponent,
        min: Double = .zero,
        max: Double = 1,
        initialValue: Float
    ) {
        self.colorComponent = colorComponent
        super.init(frame: .zero)
        
        titleView.text = colorComponent.title
        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)
        slider.value = initialValue
        titleView.textColor = .label
        slider.addAction(UIAction { [weak self] _ in
            self?.sliderValueChanged()
        }, for: .valueChanged)
        
        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureUI() {
        for view in [slider, titleView] {
            addSubview(view)
            view.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            titleView.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleView.topAnchor.constraint(equalTo: topAnchor, constant: Constants.verticalAnchorConstant),
            titleView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.leadingAnchorConstant),
            slider.topAnchor.constraint(equalTo: titleView.bottomAnchor),
            slider.centerXAnchor.constraint(equalTo: centerXAnchor),
            slider.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.verticalAnchorConstant),
            slider.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.leadingAnchorConstant),
            heightAnchor.constraint(equalToConstant: 64)
        ])
    }

    private func sliderValueChanged() { valueChanged?(Double(slider.value)) }
    
    var getValue: Float { slider.value }
    
    var getColorComponent: ColorComponent { colorComponent }
}
