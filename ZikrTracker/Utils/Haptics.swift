//
//  Haptics.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import UIKit

struct Haptics {
    static func light() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
}
