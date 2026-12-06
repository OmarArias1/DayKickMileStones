//
//  Habit.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import Foundation

struct Habit : Identifiable {
    var name: String
    var details: String
    var CurrentStreak: Int
    var longestStreak: Int
    var isCompletedToday: Bool
    var isMorningRoutine: Bool
    let id = UUID()
}
