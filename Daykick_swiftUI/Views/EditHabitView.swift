//
//  EditHabitView.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/6/26.
//

import SwiftUI
import SwiftData

struct EditHabitView : View {
    @Bindable var habit: Habit

    var body: some View {
        Form {
            Section("Details") {
                TextField("Name", text: $habit.name)
                TextField("Details", text: $habit.details)
            }

            Section("Status") {
                Toggle("Completed Today", isOn: $habit.isCompletedToday)
                Toggle("Morning Routine", isOn: $habit.isMorningRoutine)
            }

            Section("Streaks") {
                LabeledContent("Current Streak", value: "\(habit.CurrentStreak) days")
                LabeledContent("Longest Streak", value: "\(habit.longestStreak) days")
            }
        }
        .navigationTitle("Editing Habit")
    }
}

#Preview {
    NavigationStack {
        EditHabitView(habit: Habit.sampleData[0])
    }
}
