//
//  ColorComponent.swift
//  sdzauersPW1
//
//  Created by Сергей Зауэрс on 10.12.2026.
//

import Foundation

enum ColorComponent {
    case red
    case green
    case blue
    
    var title: String {
        switch self {
        case .red: "Red"
        case .green: "Green"
        case .blue: "Blue"
        }
    }
}
