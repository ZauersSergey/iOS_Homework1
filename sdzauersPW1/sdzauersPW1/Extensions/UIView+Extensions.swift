//
//  UIView+Extensions.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 25.12.2026.
//

import UIKit

extension UIView {
    func forAutoLayout() -> Self {
        self.translatesAutoresizingMaskIntoConstraints = false
        return self
    }
}
