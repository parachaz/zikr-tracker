//
//  EditCounterView.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI

struct EditCounterView: View {
    @Environment(\.dismiss) var dismiss
    
    @Bindable var counter: ZikrCounter
    @State private var newValue = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Edit Value") {
                    TextField("New Current Value", text: $newValue)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Edit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Update") {
                        if let val = Int(newValue) {
                            counter.currentValue = min(val, counter.maxValue)
                        }
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
