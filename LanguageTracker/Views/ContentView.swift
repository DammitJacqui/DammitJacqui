//
//  ContentView.swift
//  LanguageTracker
//
//  Main tab view for the app
//

import SwiftUI

struct ContentView: View {
    @State private var timerViewModel = TimerViewModel()
    @State private var selectedTab: Tab = .dashboard

    enum Tab {
        case dashboard
        case focus
        case logger
        case stats
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            // Dashboard
            LanguageListView()
                .tabItem {
                    Label("Languages", systemImage: "globe")
                }
                .tag(Tab.dashboard)

            // Focus Timer
            FocusTimerView(viewModel: timerViewModel)
                .tabItem {
                    Label("Focus", systemImage: "timer")
                }
                .tag(Tab.focus)

            // Activity Logger
            ActivityLoggerView(viewModel: timerViewModel)
                .tabItem {
                    Label("Log Time", systemImage: "clock.fill")
                }
                .tag(Tab.logger)

            // Stats & Analytics
            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(Tab.stats)
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
