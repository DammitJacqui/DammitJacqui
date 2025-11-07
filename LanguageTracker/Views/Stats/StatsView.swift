//
//  StatsView.swift
//  LanguageTracker
//
//  Overall statistics and visualizations
//

import SwiftUI
import SwiftData

struct StatsView: View {
    @Query(sort: \Language.createdAt) private var languages: [Language]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Overall Stats
                    OverallStatsCard(languages: languages)

                    // Language Comparison
                    if languages.count > 1 {
                        LanguageComparisonView(languages: languages)
                    }

                    // Recent Activity
                    RecentActivityView(languages: languages)
                }
                .padding()
            }
            .navigationTitle("Statistics")
        }
    }
}

struct OverallStatsCard: View {
    let languages: [Language]

    var totalHours: Double {
        languages.reduce(0) { $0 + $1.totalHours }
    }

    var totalSessions: Int {
        languages.reduce(0) { $0 + ($1.sessions?.count ?? 0) }
    }

    var longestStreak: Int {
        languages.map { $0.currentStreak }.max() ?? 0
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Overall Progress")
                .font(.headline)

            HStack(spacing: 16) {
                StatBox(
                    value: String(format: "%.0f", totalHours),
                    label: "Total Hours",
                    icon: "clock.fill",
                    color: .blue
                )

                StatBox(
                    value: "\(totalSessions)",
                    label: "Sessions",
                    icon: "book.fill",
                    color: .green
                )

                StatBox(
                    value: "\(longestStreak)",
                    label: "Best Streak",
                    icon: "flame.fill",
                    color: .orange
                )
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct StatBox: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(value)
                .font(.title2)
                .fontWeight(.bold)

            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }
}

struct LanguageComparisonView: View {
    let languages: [Language]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Language Comparison")
                .font(.headline)

            ForEach(languages) { language in
                HStack {
                    Text(language.name)
                        .font(.subheadline)
                        .frame(width: 80, alignment: .leading)

                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 24)
                                .cornerRadius(4)

                            Rectangle()
                                .fill(language.accentColor)
                                .frame(
                                    width: geometry.size.width * (language.totalHours / maxHours),
                                    height: 24
                                )
                                .cornerRadius(4)

                            Text(String(format: "%.1f hrs", language.totalHours))
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.leading, 8)
                        }
                    }
                    .frame(height: 24)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    var maxHours: Double {
        languages.map { $0.totalHours }.max() ?? 1
    }
}

struct RecentActivityView: View {
    let languages: [Language]

    var allSessions: [StudySession] {
        languages
            .flatMap { $0.sessions ?? [] }
            .sorted(by: { $0.startTime > $1.startTime })
            .prefix(10)
            .map { $0 }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Activity")
                .font(.headline)

            if allSessions.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "tray")
                        .font(.largeTitle)
                        .foregroundColor(.gray)

                    Text("No activity yet")
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(32)
            } else {
                ForEach(allSessions, id: \.id) { session in
                    HStack {
                        Image(systemName: session.skillType.icon)
                            .foregroundColor(session.skillType.color)
                            .frame(width: 32)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(session.language?.name ?? "Unknown")
                                .font(.subheadline)
                                .fontWeight(.medium)

                            Text(session.skillType.rawValue)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 2) {
                            Text(session.durationFormatted)
                                .font(.subheadline)
                                .fontWeight(.semibold)

                            Text(session.startTime, style: .relative)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}
