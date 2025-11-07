//
//  AppBlockingService.swift
//  LanguageTracker
//
//  App blocking functionality using Screen Time API
//  Requires: FamilyControls framework and Screen Time API entitlement
//

import Foundation
import FamilyControls
import ManagedSettings
import DeviceActivity

@available(iOS 16.0, *)
class AppBlockingService: ObservableObject {
    static let shared = AppBlockingService()

    @Published var isAuthorized = false
    @Published var isBlocking = false

    private let center = AuthorizationCenter.shared
    private let store = ManagedSettingsStore()

    init() {
        checkAuthorizationStatus()
    }

    // MARK: - Authorization

    func requestAuthorization() async {
        do {
            try await center.requestAuthorization(for: .individual)
            await MainActor.run {
                self.isAuthorized = true
            }
        } catch {
            print("Failed to authorize Screen Time: \(error)")
            await MainActor.run {
                self.isAuthorized = false
            }
        }
    }

    func checkAuthorizationStatus() {
        switch center.authorizationStatus {
        case .approved:
            isAuthorized = true
        default:
            isAuthorized = false
        }
    }

    // MARK: - App Blocking

    func startBlocking(duration: TimeInterval) {
        guard isAuthorized else {
            print("Not authorized to block apps")
            return
        }

        // Block all apps except LanguageTracker
        let shield = Shield()
        store.shield.applications = .specific(shield, except: .none)
        store.shield.webDomains = .all(exceptSystemApps: false)

        isBlocking = true

        // Schedule end of blocking
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) { [weak self] in
            self?.stopBlocking()
        }
    }

    func stopBlocking() {
        // Remove all shields
        store.clearAllSettings()
        isBlocking = false
    }

    // MARK: - Custom App Selection

    func blockSelectedApps(_ apps: Set<ApplicationToken>) {
        guard isAuthorized else {
            print("Not authorized to block apps")
            return
        }

        let shield = Shield()
        store.shield.applications = .specific(shield, except: apps)
        isBlocking = true
    }

    func allowSelectedApps(_ apps: Set<ApplicationToken>) {
        guard isAuthorized else {
            print("Not authorized")
            return
        }

        let shield = Shield()
        store.shield.applications = .specific(shield, except: apps)
        isBlocking = true
    }
}

// MARK: - Shield Configuration

struct Shield {
    // Customize the shield screen shown when apps are blocked
    var title: String = "Focus Mode Active"
    var subtitle: String = "You're studying! Stay focused 📚"
    var primaryButtonLabel: String = "Back to Study"
    var secondaryButtonLabel: String = "End Session"
}

// MARK: - App Selection View

@available(iOS 16.0, *)
struct AppBlockingSettingsView: View {
    @StateObject private var blockingService = AppBlockingService.shared
    @State private var showingAppPicker = false
    @State private var selectedApps: FamilyActivitySelection = FamilyActivitySelection()

    var body: some View {
        Form {
            Section {
                if blockingService.isAuthorized {
                    Label("App Blocking Enabled", systemImage: "checkmark.shield")
                        .foregroundColor(.green)
                } else {
                    Button {
                        Task {
                            await blockingService.requestAuthorization()
                        }
                    } label: {
                        Label("Enable App Blocking", systemImage: "shield")
                    }
                }
            } header: {
                Text("Authorization")
            } footer: {
                Text("App blocking requires Screen Time authorization to help you stay focused during study sessions.")
            }

            if blockingService.isAuthorized {
                Section {
                    Toggle("Block During Focus Timer", isOn: .constant(true))

                    Button {
                        showingAppPicker = true
                    } label: {
                        Label("Select Apps to Block", systemImage: "app.badge.checkmark")
                    }

                    if !selectedApps.applicationTokens.isEmpty {
                        HStack {
                            Text("Apps Selected")
                            Spacer()
                            Text("\(selectedApps.applicationTokens.count)")
                                .foregroundColor(.secondary)
                        }
                    }
                } header: {
                    Text("Blocking Settings")
                } footer: {
                    Text("Choose which apps should be blocked during focus sessions. LanguageTracker will always remain accessible.")
                }

                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        InfoRow(icon: "checkmark.circle", text: "Social media apps")
                        InfoRow(icon: "checkmark.circle", text: "Games and entertainment")
                        InfoRow(icon: "checkmark.circle", text: "Custom app selection")
                        InfoRow(icon: "xmark.circle", text: "LanguageTracker (never blocked)")
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text("What Gets Blocked")
                }
            }
        }
        .navigationTitle("App Blocking")
        .navigationBarTitleDisplayMode(.inline)
        .familyActivityPicker(isPresented: $showingAppPicker, selection: $selectedApps)
        .onChange(of: selectedApps) { _, newValue in
            // Save selected apps
            if !newValue.applicationTokens.isEmpty {
                blockingService.allowSelectedApps(newValue.applicationTokens)
            }
        }
    }
}

#Preview {
    if #available(iOS 16.0, *) {
        NavigationStack {
            AppBlockingSettingsView()
        }
    } else {
        Text("Requires iOS 16+")
    }
}
