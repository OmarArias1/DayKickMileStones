//
//  Habit.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import SwiftData

@Model
final class Habit {
    var name: String
    var details: String
    var CurrentStreak: Int
    var longestStreak: Int
    var isCompletedToday: Bool
    var isMorningRoutine: Bool
    
    init(name: String,
         details: String = "",
         CurrentStreak: Int = 0,
         longestStreak: Int = 0,
         isCompletedToday: Bool = false,
         isMorningRoutine: Bool = false
    ) {
        self.name = name
        self.details = details
        self.CurrentStreak = CurrentStreak
        self.longestStreak = longestStreak
        self.isCompletedToday = isCompletedToday
        self.isMorningRoutine = isMorningRoutine
    }
    
}

// sample data can delete later, loaded in application entyr point first once on a clean build with no
// habit entries inside DB
extension Habit {
    static var sampleData: [Habit] {
        [
            Habit(
                name: "Drink Water",
                details: "16 oz right after waking up",
                CurrentStreak: 12,
                longestStreak: 21,
                isCompletedToday: true,
                isMorningRoutine: true
            ),
            Habit(
                name: "Morning Walk",
                details: "20 minutes outside without phone",
                CurrentStreak: 5,
                longestStreak: 14,
                isCompletedToday: true,
                isMorningRoutine: true
            ),
            Habit(
                name: "Read 15 Pages",
                details: "Non-fiction before bed",
                CurrentStreak: 0,
                longestStreak: 18,
                isCompletedToday: false,
                isMorningRoutine: false
            ),
            Habit(
                name: "Code for 1 Hour",
                details: "Work on Daykick SwiftUI app",
                CurrentStreak: 8,
                longestStreak: 8,
                isCompletedToday: false,
                isMorningRoutine: false
            ),
            Habit(
                name: "Stretch",
                isMorningRoutine: true
            )
        ]
    }
}

// Delte later, this is temp. just for previews not acutal application logic
extension ModelContainer {
    @MainActor
    static var preview: ModelContainer {
        let container = try! ModelContainer(
            for: Habit.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        Habit.sampleData.forEach { container.mainContext.insert($0) }
        return container
    }
}
