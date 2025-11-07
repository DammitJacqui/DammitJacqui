//
//  SettingsView.swift
//  LanguageTracker
//
//  Main settings and preferences
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    @AppStorage("appTheme") private var appTheme = "system"
    @AppStorage("defaultTimerDuration") private var defaultTimerDuration = 25
    @AppStorage("enableHaptics") private var enableHaptics = true
    @AppStorage("enableSounds") private var enableSounds = true

    var body: some View {
        NavigationStack {
            Form {
                // Profile Section
                Section {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Language Learner")
                                .font(.title3)
                                .fontWeight(.semibold)

                            Text("Polyglot in Progress")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.leading, 8)
                    }
                    .padding(.vertical, 8)
                }

                // Timer Settings
                Section {
                    Picker("Default Duration", selection: $defaultTimerDuration) {
                        Text("15 min").tag(15)
                        Text("25 min").tag(25)
                        Text("45 min").tag(45)
                        Text("60 min").tag(60)
                    }

                    Toggle("Enable Haptics", isOn: $enableHaptics)

                    Toggle("Enable Sounds", isOn: $enableSounds)
                } header: {
                    Text("Timer")
                } footer: {
                    Text("Customize your focus timer experience")
                }

                // Appearance
                Section {
                    Picker("Theme", selection: $appTheme) {
                        Text("System").tag("system")
                        Text("Light").tag("light")
                        Text("Dark").tag("dark")
                    }
                } header: {
                    Text("Appearance")
                }

                // Data & Privacy
                Section {
                    NavigationLink {
                        ExportDataView()
                    } label: {
                        Label("Export Data", systemImage: "square.and.arrow.up")
                    }

                    NavigationLink {
                        NotificationSettingsView()
                    } label: {
                        Label("Notifications", systemImage: "bell")
                    }

                    NavigationLink {
                        iCloudSyncView()
                    } label: {
                        Label("iCloud Sync", systemImage: "icloud")
                    }
                } header: {
                    Text("Data & Privacy")
                }

                // About
                Section {
                    NavigationLink {
                        AchievementsView()
                    } label: {
                        Label("Achievements", systemImage: "trophy")
                    }

                    Button {
                        hasCompletedOnboarding = false
                    } label: {
                        Label("Show Onboarding", systemImage: "info.circle")
                    }

                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    Link(destination: URL(string: "https://github.com")!) {
                        Label("GitHub Repository", systemImage: "link")
                    }
                } header: {
                    Text("About")
                }

                // Support
                Section {
                    Link(destination: URL(string: "mailto:support@languagetracker.app")!) {
                        Label("Contact Support", systemImage: "envelope")
                    }

                    Link(destination: URL(string: "https://languagetracker.app/privacy")!) {
                        Label("Privacy Policy", systemImage: "hand.raised")
                    }

                    Link(destination: URL(string: "https://languagetracker.app/terms")!) {
                        Label("Terms of Service", systemImage: "doc.text")
                    }
                } header: {
                    Text("Support")
                }

                // Danger Zone
                Section {
                    Button(role: .destructive) {
                        // TODO: Show confirmation dialog
                    } label: {
                        Label("Clear All Data", systemImage: "trash")
                    }
                } header: {
                    Text("Danger Zone")
                } footer: {
                    Text("This action cannot be undone. Please export your data first.")
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct iCloudSyncView: View {
    @AppStorage("iCloudSyncEnabled") private var iCloudSyncEnabled = false
    @State private var lastSyncDate: Date?

    var body: some View {
        Form {
            Section {
                Toggle("Enable iCloud Sync", isOn: $iCloudSyncEnabled)

                if iCloudSyncEnabled {
                    HStack {
                        Text("Status")
                        Spacer()
                        Label("Synced", systemImage: "checkmark.icloud")
                            .foregroundColor(.green)
                            .font(.subheadline)
                    }

                    if let lastSync = lastSyncDate {
                        HStack {
                            Text("Last Sync")
                            Spacer()
                            Text(lastSync, style: .relative)
                                .foregroundColor(.secondary)
                        }
                    }

                    Button {
                        // Trigger manual sync
                    } label: {
                        Label("Sync Now", systemImage: "arrow.triangle.2.circlepath")
                    }
                }
            } header: {
                Text("iCloud")
            } footer: {
                Text("Sync your language learning data across all your Apple devices")
            }

            Section {
                VStack(alignment: .leading, spacing: 12) {
                    InfoRow(icon: "checkmark.circle", text: "All languages and sessions")
                    InfoRow(icon: "checkmark.circle", text: "Goals and achievements")
                    InfoRow(icon: "checkmark.circle", text: "Journal entries")
                    InfoRow(icon: "checkmark.circle", text: "Settings and preferences")
                }
                .padding(.vertical, 4)
            } header: {
                Text("What's Synced")
            }

            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Label("End-to-end encrypted", systemImage: "lock.shield")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Label("Only accessible on your devices", systemImage: "iphone.and.ipad")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            } header: {
                Text("Privacy")
            }
        }
        .navigationTitle("iCloud Sync")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    SettingsView()
}
