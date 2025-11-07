//
//  LanguageTrackerWidget.swift
//  LanguageTrackerWidget
//
//  Home screen widgets showing daily progress and streaks
//

import WidgetKit
import SwiftUI
import SwiftData

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> ProgressEntry {
        ProgressEntry(date: Date(), todayHours: 2.5, weekStreak: 7, activeLanguages: 3)
    }

    func getSnapshot(in context: Context, completion: @escaping (ProgressEntry) -> ()) {
        let entry = ProgressEntry(date: Date(), todayHours: 2.5, weekStreak: 7, activeLanguages: 3)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        Task {
            let entries = await generateEntries()
            let timeline = Timeline(entries: entries, policy: .atEnd)
            completion(timeline)
        }
    }

    func generateEntries() async -> [ProgressEntry] {
        // Fetch data from app's shared container
        let stats = await fetchTodayStats()

        var entries: [ProgressEntry] = []
        let currentDate = Date()

        // Update every hour
        for hourOffset in 0..<24 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = ProgressEntry(
                date: entryDate,
                todayHours: stats.todayHours,
                weekStreak: stats.weekStreak,
                activeLanguages: stats.activeLanguages
            )
            entries.append(entry)
        }

        return entries
    }

    func fetchTodayStats() async -> (todayHours: Double, weekStreak: Int, activeLanguages: Int) {
        // TODO: Implement shared data container access
        // For now, return sample data
        return (2.5, 7, 3)
    }
}

struct ProgressEntry: TimelineEntry {
    let date: Date
    let todayHours: Double
    let weekStreak: Int
    let activeLanguages: Int
}

// MARK: - Small Widget
struct SmallWidgetView: View {
    let entry: ProgressEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                // Mascot icon
                Text("한")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)

                // Today's hours
                VStack(spacing: 2) {
                    Text(String(format: "%.1f", entry.todayHours))
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("hrs today")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.9))
                }

                // Streak badge
                if entry.weekStreak > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "flame.fill")
                            .font(.caption2)
                        Text("\(entry.weekStreak)")
                            .font(.caption2)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.orange)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(8)
                }
            }
        }
    }
}

// MARK: - Medium Widget
struct MediumWidgetView: View {
    let entry: ProgressEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 16) {
                // Left side - Mascot and hours
                VStack(spacing: 8) {
                    Text("한")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)

                    VStack(spacing: 2) {
                        Text(String(format: "%.1f", entry.todayHours))
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(.white)

                        Text("hours today")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .frame(maxWidth: .infinity)

                Divider()
                    .background(Color.white.opacity(0.3))

                // Right side - Stats
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "flame.fill")
                            .foregroundColor(.orange)
                        Text("\(entry.weekStreak) day streak")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)

                    HStack {
                        Image(systemName: "globe")
                            .foregroundColor(.green)
                        Text("\(entry.activeLanguages) languages")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)

                    Text("Keep it up! 💪")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding()
        }
    }
}

// MARK: - Large Widget
struct LargeWidgetView: View {
    let entry: ProgressEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 16) {
                // Header
                HStack {
                    Text("한")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)

                    Spacer()

                    HStack(spacing: 4) {
                        Image(systemName: "flame.fill")
                            .font(.title3)
                        Text("\(entry.weekStreak)")
                            .font(.title3)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.orange)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(12)
                }

                // Main stat
                VStack(spacing: 4) {
                    Text(String(format: "%.1f", entry.todayHours))
                        .font(.system(size: 56, weight: .bold))
                        .foregroundColor(.white)

                    Text("hours studied today")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.9))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(Color.white.opacity(0.15))
                .cornerRadius(16)

                // Stats grid
                HStack(spacing: 12) {
                    StatBox(
                        icon: "globe",
                        value: "\(entry.activeLanguages)",
                        label: "Languages"
                    )

                    StatBox(
                        icon: "target",
                        value: "5/7",
                        label: "Days This Week"
                    )

                    StatBox(
                        icon: "chart.line.uptrend.xyaxis",
                        value: "8.2",
                        label: "Weekly Avg"
                    )
                }

                Spacer()

                // Motivational message
                Text("You're on fire! Keep up the great work! 🔥")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
    }
}

struct StatBox: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.white)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(label)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.2))
        .cornerRadius(12)
    }
}

// MARK: - Widget Configuration
struct LanguageTrackerWidget: Widget {
    let kind: String = "LanguageTrackerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            LanguageTrackerWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Language Progress")
        .description("Track your daily language learning progress")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

struct LanguageTrackerWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: ProgressEntry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
        case .systemMedium:
            MediumWidgetView(entry: entry)
        case .systemLarge:
            LargeWidgetView(entry: entry)
        default:
            SmallWidgetView(entry: entry)
        }
    }
}

#Preview(as: .systemSmall) {
    LanguageTrackerWidget()
} timeline: {
    ProgressEntry(date: .now, todayHours: 2.5, weekStreak: 7, activeLanguages: 3)
}

#Preview(as: .systemMedium) {
    LanguageTrackerWidget()
} timeline: {
    ProgressEntry(date: .now, todayHours: 2.5, weekStreak: 7, activeLanguages: 3)
}

#Preview(as: .systemLarge) {
    LanguageTrackerWidget()
} timeline: {
    ProgressEntry(date: .now, todayHours: 2.5, weekStreak: 7, activeLanguages: 3)
}
