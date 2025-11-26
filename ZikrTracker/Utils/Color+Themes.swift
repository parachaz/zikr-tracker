//
//  Color+Themes.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI

extension Color {
    static let islamicGreen = Color(hex: "#0A7A4B")
    static let islamicGold  = Color(hex: "#D4AF37")
    static let nightBlue    = Color(hex: "#0E1A2B")
    static let softCream    = Color(hex: "#FFF8E7")
}

// Allow hex-based color initialization
extension Color {
    init(hex: String) {
        var hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >>  8) & 0xFF) / 255
        let b = Double((int      ) & 0xFF) / 255
        let a = Double((int >> 24) & 0xFF) / 255
        
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a == 0 ? 1 : a)
    }
}
