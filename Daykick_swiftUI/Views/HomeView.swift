//
//  HomeView.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//
import SwiftUI

struct HomeView : View {
    var body: some View {
        
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Good morning!")
                    .font(.title)
                    .bold()
                
                DailySummaryCard()
                
               // MARK: - NAV LINK/BUTTON
                NavigationLink {
                    HabitListView()
                        .navigationTitle("Your Habits")
                } label: {
                    Text("View Habits")
                        .frame(maxWidth: .infinity)
                    
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.top, 25)
                
                // MARK: - NAV LINK/BUTTON
                 NavigationLink {
                     NewHabitView()
                         .navigationTitle("New Habit")
                 } label: {
                     Text("New Habit")
                         .frame(maxWidth: .infinity)
                     
                 }
                 .buttonStyle(.borderedProminent)
                 .controlSize(.large)
                 // MARK: -
                
                Spacer()
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .navigationTitle("Daykick")
        }
    }
}

private func DailySummaryCard() -> some View {
    VStack(alignment: .leading) {
        Text("\(Date.now, format: .dateTime.weekday(.wide).month(.wide).hour().minute())")
        Text("2 of 5 habits done today")
            .bold()
        Text("Best current streak: 14 days")
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding()
    .background(Color(.systemGray5))
    .clipShape(RoundedRectangle(cornerRadius: 10))
}

#Preview {
    HomeView()
}
