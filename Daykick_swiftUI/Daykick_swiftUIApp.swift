//
//  Daykick_swiftUIApp.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//

import SwiftUI
import SwiftData

@main
struct Daykick_swiftUIApp: App {

    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        // { ... } is the part the fills DB with hardcoded sample data ONCE, can delete later
        .modelContainer(for: Habit.self) { result in
            guard let container = try? result.get(),
                  (try? container.mainContext.fetchCount(FetchDescriptor<Habit>())) == 0 else { return }
            Habit.sampleData.forEach { container.mainContext.insert($0) }
        }
    }
}
