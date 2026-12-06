//
//  HabitListView.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import SwiftUI
import SwiftData

struct HabitListView : View {
    @Query private var habits: [Habit]
    
    var body : some View {
        NavigationStack {
            List(habits) { habit in
                NavigationLink {
                    RemindersVeiw()
                        .navigationTitle("Test Title")
                } label: {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(habit.name)
                                .font(.headline)
                            if !habit.details.isEmpty {
                                Text(habit.details)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        Spacer()
                        
                        Text("🔥 \(habit.CurrentStreak)")
                            .font(.subheadline)
                    }
                    .padding()
                    .border(.red)
                }
            }
        }
    }
}

#Preview {
    HabitListView()
}
