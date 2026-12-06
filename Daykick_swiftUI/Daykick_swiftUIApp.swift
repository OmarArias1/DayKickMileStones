//
//  Daykick_swiftUIApp.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import SwiftUI

@main
struct Daykick_swiftUIApp: App {
    @State private var habitStore = HabitStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(habitStore)
        }
    }
}
