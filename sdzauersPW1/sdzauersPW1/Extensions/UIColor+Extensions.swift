//
//  UIColor+Extensions.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import UIKit

extension UIColor {
    convenience init?(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        guard let value = UInt64(hex, radix: 16), hex.count == 6 else { return nil }

        let r = CGFloat((value >> 16) & 0xFF) / 255
        let g = CGFloat((value >> 8) & 0xFF) / 255
        let b = CGFloat(value & 0xFF) / 255
        
        self.init(
            red: r,
            green: g,
            blue: b,
            alpha: 1
        )
    }
    
    var hexString: String? {
        guard let components = cgColor.components, components.count >= 3 else { return nil }
        
        let r = Int(components[0] * 255)
        let g = Int(components[1] * 255)
        let b = Int(components[2] * 255)
        
        return String(format: "#%02X%02X%02X", r, g, b)
    }
        
    var rgb: (red: CGFloat, green: CGFloat, blue: CGFloat)? {
        var r: CGFloat = .zero
        var g: CGFloat = .zero
        var b: CGFloat = .zero
        
        guard getRed(&r, green: &g, blue: &b, alpha: nil) else { return nil }
        return (r, g, b)
    }
    
    static var random: UIColor {
        let r: CGFloat = .random(in: 0...1)
        let g: CGFloat = .random(in: 0...1)
        let b: CGFloat = .random(in: 0...1)
        
        return UIColor(red: r, green: g, blue: b, alpha: 1)
    }
}
