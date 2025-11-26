//
//  CongratsModalView.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI

struct CongratsModalView: View {
    @Environment(\.dismiss) var dismiss
    @Bindable var counter: ZikrCounter
    
    var body: some View {
        ZStack {
            Color.nightBlue.opacity(0.95).ignoresSafeArea()
            
            VStack(spacing: 28) {
                Text("🎉 MashaAllah!")
                    .font(.custom("ScheherazadeNew-Bold", size: 40))
                    .foregroundColor(Color.islamicGold)
                    .shadow(color: Color.islamicGold.opacity(0.4), radius: 8)
                
                Text("You have completed your zikr.")
                    .font(.title3)
                    .foregroundColor(.softCream)
                
                Button("Reset Counter") {
                    counter.currentValue = 0
                    dismiss()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.islamicGreen)
                .foregroundColor(.softCream)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                
                Button("Back to List") {
                    dismiss()
                }
                .foregroundColor(.islamicGold)
                .padding(.top, 6)
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.nightBlue.opacity(0.8))
                    .shadow(color: .black.opacity(0.4), radius: 20)
            )
            .padding()
        }
    }
}
