//
//  CounterDetailView.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//
import SwiftUI

struct CounterDetailView: View {
    @Bindable var counter: ZikrCounter
    @State private var showEdit = false
    @State private var showCongrats = false
    
    var progress: Double {
        Double(counter.currentValue) / Double(counter.maxValue)
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.nightBlue, .islamicGreen.opacity(0.75)],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text(counter.title)
                    .font(.custom("ScheherazadeNew-Bold", size: 36))
                    .foregroundColor(.islamicGold)
                
                Text("Goal: \(counter.maxValue)")
                    .font(.title3)
                    .foregroundColor(.softCream.opacity(0.9))
                
                // Islamic-styled ring
                ZStack {
                    Circle()
                        .stroke(Color.softCream.opacity(0.15), lineWidth: 20)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            ringColor(for: progress),
                            style: StrokeStyle(lineWidth: 20, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .shadow(color: Color.islamicGold.opacity(0.4), radius: 12)
                        .animation(.easeInOut(duration: 0.4), value: counter.currentValue)
                    
                    Text("\(Int(progress * 100))%")
                        .font(.custom("ScheherazadeNew-Bold", size: 32))
                        .foregroundColor(.softCream)
                }
                .frame(width: 260, height: 260)
                .contentShape(Rectangle())
                .onTapGesture { handleTap() }
                
                Spacer()
                
                HStack {
                    Button {
                        showEdit = true
                    } label: {
                        Image(systemName: "pencil.circle.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.islamicGold)
                    }
                    
                    Spacer()
                    
                    Button {
                        counter.currentValue = 0
                    } label: {
                        Image(systemName: "arrow.counterclockwise.circle.fill")
                            .font(.system(size: 48))
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 60)
                
                Spacer()
            }
        }
        .sheet(isPresented: $showEdit) {
            EditCounterView(counter: counter)
        }
        .sheet(isPresented: $showCongrats) {
            CongratsModalView(counter: counter)
        }
    }
    
    func handleTap() {
        guard counter.currentValue < counter.maxValue else { return }
        counter.currentValue += 1
        
        if counter.currentValue == counter.maxValue {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                showCongrats = true
            }
        }
    }
}
