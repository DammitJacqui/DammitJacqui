//
//  NotificationSettingsView.swift
//  LanguageTracker
//
//  Configure notification preferences
//

import SwiftUI

struct NotificationSettingsView: View {
    @StateObject private var notificationService = NotificationService.shared
    @State private var dailyReminderEnabled = false
    @State private var reminderTime = Date()
    @State private var streakWarningsEnabled = true
    @State private var goalNotificationsEnabled = true
    @State private var achievementNotificationsEnabled = true
    @State private var motivationalMessagesEnabled = false

    var body: some View {
        Form {
            Section {
                if notificationService.isAuthorized {
                    Label("Notifications Enabled", systemImage: "checkmark.circle.fill")
                        .foregroundColor(.green)
                } else {
                    Button {
                        Task {
                            await notificationService.requestAuthorization()
                        }
                    } label: {
                        Label("Enable Notifications", systemImage: "bell.badge")
                    }
                }
            } header: {
                Text("Authorization")
            } footer: {
                Text("Allow notifications to receive study reminders and streak warnings.")
            }

            if notificationService.isAuthorized {
                Section {
                    Toggle("Daily Study Reminder", isOn: $dailyReminderEnabled)
                        .onChange(of: dailyReminderEnabled) { _, newValue in
                            if newValue {
                                scheduleDailyReminder()
                            } else {
                                notificationService.cancelDailyReminder()
                            }
                        }

                    if dailyReminderEnabled {
                        DatePicker(
                            "Reminder Time",
                            selection: $reminderTime,
                            displayedComponents: .hourAndMinute
                        )
                        .onChange(of: reminderTime) { _, _ in
                            scheduleDailyReminder()
                        }
                    }
                } header: {
                    Text("Daily Reminders")
                } footer: {
                    Text("Get a daily notification to keep your study streak going.")
                }

                Section {
                    Toggle("Streak Warnings", isOn: $streakWarningsEnabled)

                    Toggle("Goal Milestones", isOn: $goalNotificationsEnabled)

                    Toggle("Achievement Unlocked", isOn: $achievementNotificationsEnabled)

                    Toggle("Motivational Messages", isOn: $motivationalMessagesEnabled)
                } header: {
                    Text("Notification Types")
                } footer: {
                    Text("Choose which types of notifications you'd like to receive.")
                }

                Section {
                    Button(role: .destructive) {
                        notificationService.clearAllNotifications()
                    } label: {
                        Label("Clear All Notifications", systemImage: "trash")
                    }
                } header: {
                    Text("Management")
                }
            }
        }
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadSettings()
        }
    }

    private func scheduleDailyReminder() {
        let components = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        if let hour = components.hour, let minute = components.minute {
            notificationService.scheduleDailyReminder(at: hour, minute: minute)
        }
    }

    private func loadSettings() {
        // Load from UserDefaults
        dailyReminderEnabled = UserDefaults.standard.bool(forKey: "dailyReminderEnabled")
        streakWarningsEnabled = UserDefaults.standard.bool(forKey: "streakWarningsEnabled")
        goalNotificationsEnabled = UserDefaults.standard.bool(forKey: "goalNotificationsEnabled")
        achievementNotificationsEnabled = UserDefaults.standard.bool(forKey: "achievementNotificationsEnabled")
        motivationalMessagesEnabled = UserDefaults.standard.bool(forKey: "motivationalMessagesEnabled")

        if let savedTime = UserDefaults.standard.object(forKey: "reminderTime") as? Date {
            reminderTime = savedTime
        }
    }

    private func saveSettings() {
        UserDefaults.standard.set(dailyReminderEnabled, forKey: "dailyReminderEnabled")
        UserDefaults.standard.set(streakWarningsEnabled, forKey: "streakWarningsEnabled")
        UserDefaults.standard.set(goalNotificationsEnabled, forKey: "goalNotificationsEnabled")
        UserDefaults.standard.set(achievementNotificationsEnabled, forKey: "achievementNotificationsEnabled")
        UserDefaults.standard.set(motivationalMessagesEnabled, forKey: "motivationalMessagesEnabled")
        UserDefaults.standard.set(reminderTime, forKey: "reminderTime")
    }
}

#Preview {
    NavigationStack {
        NotificationSettingsView()
    }
}
