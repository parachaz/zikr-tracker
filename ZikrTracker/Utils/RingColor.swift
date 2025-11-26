//
//  RingColor.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI

/// Islamic-themed ring colors:
/// Green → Blue → Purple → Gold at completion
func ringColor(for progress: Double) -> Color {
    switch progress {
    case 0..<0.33: return .islamicGreen
    case 0.33..<0.66: return .blue
    case 0.66..<1.0: return .purple
    default: return .islamicGold
    }
}
