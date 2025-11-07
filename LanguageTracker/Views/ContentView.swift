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
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    enum Tab {
        case dashboard
        case focus
        case logger
        case achievements
        case settings
    }

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                mainTabView
            } else {
                OnboardingView(isOnboardingComplete: $hasCompletedOnboarding)
            }
        }
    }

    var mainTabView: some View {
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

            // Achievements
            AchievementsView()
                .tabItem {
                    Label("Achievements", systemImage: "trophy.fill")
                }
                .tag(Tab.achievements)

            // Settings
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(Tab.settings)
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
