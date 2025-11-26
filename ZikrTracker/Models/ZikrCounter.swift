//
//  ZikrCounter.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//
import SwiftData
import Foundation

@Model
final class ZikrCounter {
    @Attribute(.unique) var id: UUID
    var title: String
    var maxValue: Int
    var currentValue: Int
    var timeFrame: TimeFrame
    var createdAt: Date
    
    init(title: String, maxValue: Int, timeFrame: TimeFrame) {
        self.id = UUID()
        self.title = title
        self.maxValue = maxValue
        self.currentValue = 0
        self.timeFrame = timeFrame
        self.createdAt = Date()
    }
}

