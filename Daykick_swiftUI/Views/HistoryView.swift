//
//  HistoryView.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    // Reads every saved habit from SwiftData
    @Query private var habits: [Habit]

    // Streak lengths that earn a badge
    let milestones = [7, 30, 100]

    var body: some View {
        NavigationStack {
            List {
                // Today's summary
                VStack(alignment: .leading) {
                    Text("🔥 \(habits.filter { $0.isCompletedToday }.count) of \(habits.count) habits done today")
                        .font(.headline)
                    Text("Best streak ever: \(habits.map { $0.longestStreak }.max() ?? 0) days")
                }

                // One row per habit with its badges and next goal
                ForEach(habits) { habit in
                    VStack(alignment: .leading) {
                        // Celebrate when the current streak just hit a milestone
                        if milestones.contains(habit.CurrentStreak) {
                            VStack {
                                Text("🐱")
                                    .font(.system(size: 60))
                                Text("👏 \(habit.CurrentStreak)-day streak! 👏")
                                    .font(.headline)
                            }
                            .frame(maxWidth: .infinity)
                        }

                        HStack {
                            Text(habit.name)
                                .font(.headline)
                            Spacer()
                            Text("🔥 \(habit.CurrentStreak)")
                        }

                        // Badges: orange once earned, gray while locked
                        HStack {
                            ForEach(milestones, id: \.self) { m in
                                Text("🏅 \(m)")
                                    .foregroundColor(habit.longestStreak >= m ? .orange : .gray)
                            }
                        }

                        // Next badge the current streak is working toward
                        let next = milestones.first { $0 > habit.CurrentStreak } ?? 100

                        if habit.CurrentStreak == 0 && habit.longestStreak > 0 {
                            Text("Longest was \(habit.longestStreak). Start again today!")
                                .foregroundColor(.gray)
                        } else if habit.CurrentStreak < 100 {
                            Text("\(next - habit.CurrentStreak) days to the \(next)-day badge")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("History")
        }
    }
}

#Preview {
    // Temporary database just for the preview
    let container = try! ModelContainer(for: Habit.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))

    // Fill it with Omar's sample habits
    let habits = Habit.sampleData
    habits[1].CurrentStreak = 7    // preview only: shows the cat celebration
    for habit in habits {
        container.mainContext.insert(habit)
    }

    return HistoryView()
        .modelContainer(container)
}
