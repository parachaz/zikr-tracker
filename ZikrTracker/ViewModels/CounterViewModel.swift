//
//  CounterViewModel.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import Foundation
import SwiftData
import SwiftUI

@Observable
class CounterViewModel {
    func increment(_ counter: ZikrCounter) {
        if counter.currentValue < counter.maxValue {
            counter.currentValue += 1
        }
    }
    
    func reset(_ counter: ZikrCounter) {
        counter.currentValue = 0
    }
    
    func update(_ counter: ZikrCounter, value: Int) {
        counter.currentValue = min(value, counter.maxValue)
    }
}
