//
//  CounterListView.swift
//  ZikrTracker
//
//  Created by Zaheer Paracha on 11/25/25.
//

import SwiftUI
import SwiftData

struct CounterListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \ZikrCounter.createdAt) private var counters: [ZikrCounter]
    
    @State private var showingAdd = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    colors: [.nightBlue, .islamicGreen.opacity(0.75)],
                    startPoint: .top, endPoint: .bottom
                )
                .ignoresSafeArea()
                
                List {
                    ForEach(counters) { counter in
                        NavigationLink(value: counter) {
                            CounterListRow(counter: counter)
                                .listRowSeparator(.hidden)
                        }
                        .listRowBackground(Color.clear)
                    }
                    .onDelete(perform: deleteCounter)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Zikr Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.islamicGreen, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.islamicGold)
                    }
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddCounterView()
            }
            .navigationDestination(for: ZikrCounter.self) { counter in
                CounterDetailView(counter: counter)
            }
        }
    }
    
    func deleteCounter(at offsets: IndexSet) {
        offsets.forEach { context.delete(counters[$0]) }
    }
}
