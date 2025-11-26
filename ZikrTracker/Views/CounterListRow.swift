//
//  CounterListRow.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//
import SwiftUI

struct CounterListRow: View {
    let counter: ZikrCounter
    
    var progress: Double {
        guard counter.maxValue > 0 else { return 0 }
        return Double(counter.currentValue) / Double(counter.maxValue)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(counter.title)
                .font(.custom("ScheherazadeNew-Bold", size: 22))
                .foregroundColor(.softCream)
            
            ProgressView(value: progress)
                .tint(.islamicGold)
                .scaleEffect(x: 1, y: 1.4, anchor: .center)
            
            Text("\(counter.currentValue) / \(counter.maxValue)")
                .font(.caption)
                .foregroundColor(.softCream.opacity(0.7))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.nightBlue.opacity(0.7))
                .shadow(color: .islamicGold.opacity(0.2), radius: 6)
        )
        .padding(.vertical, 4)
    }
}
