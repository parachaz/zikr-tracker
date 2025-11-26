//
//  AddCounterScreen.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI
import SwiftData

struct AddCounterView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    
    @State private var title = ""
    @State private var maxValue = ""
    @State private var timeFrame: TimeFrame = .infinite
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Counter Info") {
                    TextField("Title", text: $title)
                    TextField("Goal (Number)", text: $maxValue)
                        .keyboardType(.numberPad)
                    
                    Picker("Time Frame", selection: $timeFrame) {
                        ForEach(TimeFrame.allCases, id: \.self) { frame in
                            Text(frame.rawValue.capitalized).tag(frame)
                        }
                    }
                }
            }
            .navigationTitle("Add Counter")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveCounter() }
                        .disabled(title.isEmpty || Int(maxValue) == nil)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
    
    func saveCounter() {
        guard let max = Int(maxValue), max > 0 else { return }
        
        let counter = ZikrCounter(
            title: title,
            maxValue: max,
            timeFrame: timeFrame
        )
        
        context.insert(counter)
        dismiss()
    }
}
