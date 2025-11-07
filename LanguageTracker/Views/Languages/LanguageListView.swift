//
//  LanguageListView.swift
//  LanguageTracker
//
//  Main dashboard showing all languages
//

import SwiftUI
import SwiftData

struct LanguageListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Language.createdAt) private var languages: [Language]

    @State private var showingAddLanguage = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Header Stats
                    if !languages.isEmpty {
                        VStack(spacing: 12) {
                            Text("\(languages.count)")
                                .font(.system(size: 48, weight: .bold))
                            Text(languages.count == 1 ? "Language" : "Languages")
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            Text("\(totalHoursFormatted)")
                                .font(.title2)
                                .fontWeight(.semibold)
                            Text("Total Hours Logged")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(.systemGray6))
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }

                    // Language Cards
                    LazyVStack(spacing: 16) {
                        ForEach(languages) { language in
                            NavigationLink {
                                LanguageDetailView(language: language)
                            } label: {
                                LanguageCard(language: language)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)

                    // Empty State
                    if languages.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "globe.americas.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.blue.opacity(0.5))

                            Text("Start Your Language Journey")
                                .font(.title2)
                                .fontWeight(.bold)

                            Text("Add your first language to begin tracking your progress")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)

                            Button {
                                showingAddLanguage = true
                            } label: {
                                Label("Add Language", systemImage: "plus.circle.fill")
                                    .font(.headline)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                        }
                        .padding(40)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("My Languages")
            .toolbar {
                if !languages.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button {
                            showingAddLanguage = true
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddLanguage) {
                AddLanguageView()
            }
        }
    }

    private var totalHoursFormatted: String {
        let total = languages.reduce(0) { $0 + $1.totalHours }
        return String(format: "%.1f", total)
    }
}

struct LanguageCard: View {
    let language: Language

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(language.name)
                        .font(.title2)
                        .fontWeight(.bold)

                    if !language.nativeName.isEmpty {
                        Text(language.nativeName)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                // Streak Badge
                if language.currentStreak > 0 {
                    VStack(spacing: 2) {
                        Image(systemName: "flame.fill")
                            .foregroundColor(.orange)
                        Text("\(language.currentStreak)")
                            .font(.caption)
                            .fontWeight(.bold)
                    }
                    .padding(8)
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(8)
                }
            }

            // Hours Stats
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(String(format: "%.1f hrs", language.totalHours))
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("Total")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Divider()
                    .frame(height: 30)

                VStack(alignment: .leading, spacing: 2) {
                    Text(String(format: "%.1f hrs", language.hoursThisWeek))
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("This Week")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()
            }

            // Skill Distribution
            HStack(spacing: 8) {
                ForEach(SkillType.allCases, id: \.self) { skill in
                    VStack(spacing: 4) {
                        Image(systemName: skill.icon)
                            .font(.caption)
                        Text(String(format: "%.0f", language.hoursForSkill(skill)))
                            .font(.caption2)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(skill.color.opacity(0.1))
                    .cornerRadius(6)
                }
            }
        }
        .padding()
        .background(language.accentColor.opacity(0.1))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(language.accentColor.opacity(0.3), lineWidth: 2)
        )
    }
}
