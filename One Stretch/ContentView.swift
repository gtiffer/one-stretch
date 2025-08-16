//
//  ContentView.swift
//  One Stretch
//
//  Created by Gustavo Tiffer on 8/15/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @StateObject private var stretchManager = StretchManager.shared
    
    var body: some View {
        TabView(selection: $selectedTab) {
            DailyStretchView()
                .tabItem {
                    Label("Today", systemImage: "figure.flexibility")
                }
                .tag(0)
                .badge(stretchManager.todayCompleted ? nil : "!")
            
            ProgressView()
                .tabItem {
                    Label("Progress", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(1)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(2)
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
