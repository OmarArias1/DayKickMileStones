//
//  NewHabitView.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/6/26.
//

import SwiftUI
import SwiftData

struct NewHabitView: View {
    // The database, used to save the new habit
    @Environment(\.modelContext) private var context

    // What the user types; the screen updates when these change
    @State private var name = ""
    @State private var details = ""
    @State private var message = ""

    var body: some View {
        VStack() {
            TextField("Habit name", text: $name)
                .font(.title2)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            TextField("Details (optional)", text: $details, axis: .vertical)
                .lineLimit(8)
                .font(.title2)
                .frame(maxWidth: .infinity)
                .padding()
                .padding(.bottom, 100)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            Button() {
                // Create the habit and save it to the database
                context.insert(Habit(name: name, details: details))

                // Clear the form so another habit can be added
                message = "Saved \(name)!"
                name = ""
                details = ""
            } label: {
                Text("Save Habit")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .disabled(name.isEmpty)   // can't save a habit with no name

            Text(message)
                .foregroundColor(.green)

            Spacer()
        }
        .padding()
        .navigationTitle("New Habit")
    }
}

#Preview {
    NavigationStack {
        NewHabitView()
    }
    .modelContainer(for: Habit.self, inMemory: true)
}
