//
//  ZikrTrackerApp.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI
import SwiftData

@main
struct ZikrTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            CounterListView()
        }
        .modelContainer(for: [ZikrCounter.self])
    }
}

