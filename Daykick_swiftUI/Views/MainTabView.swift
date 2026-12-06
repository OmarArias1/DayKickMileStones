//
//  TabBarController.swift
//  Daykick_swiftUI
//
//  Created by Omar Arias on 12/5/26.
//
import SwiftUI

struct MainTabView : View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeView()
            }
            Tab("History", systemImage: "clock") {
                HistoryView()
            }
            Tab("Remidners", systemImage: "bell") {
                RemindersVeiw()
            }
        }
    }
}

#Preview {
    MainTabView()
}
