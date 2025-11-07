//
//  CalendarHeatmapView.swift
//  LanguageTracker
//
//  GitHub-style contribution heatmap for study activity
//

import SwiftUI

struct CalendarHeatmapView: View {
    let sessions: [StudySession]
    let color: Color

    private let columns = 53 // ~1 year of weeks
    private let cellSize: CGFloat = 12
    private let cellSpacing: CGFloat = 2

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Activity")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: cellSpacing) {
                    // Days of week labels
                    VStack(spacing: cellSpacing) {
                        ForEach(["Mon", "Wed", "Fri"], id: \.self) { day in
                            Text(day)
                                .font(.system(size: 8))
                                .foregroundColor(.secondary)
                                .frame(height: cellSize)
                        }
                    }
                    .frame(width: 30)

                    // Heatmap grid
                    LazyHGrid(rows: Array(repeating: GridItem(.fixed(cellSize), spacing: cellSpacing), count: 7), spacing: cellSpacing) {
                        ForEach(dateRange, id: \.self) { date in
                            HeatmapCell(
                                date: date,
                                hours: hoursForDate(date),
                                color: color
                            )
                        }
                    }
                }
                .padding(.horizontal)
            }

            // Legend
            HStack(spacing: 4) {
                Text("Less")
                    .font(.caption2)
                    .foregroundColor(.secondary)

                ForEach(0..<5) { level in
                    Rectangle()
                        .fill(intensityColor(level: level))
                        .frame(width: cellSize, height: cellSize)
                        .cornerRadius(2)
                }

                Text("More")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal)
        }
    }

    private var dateRange: [Date] {
        let endDate = Date()
        let startDate = Calendar.current.date(byAdding: .day, value: -364, to: endDate)!

        var dates: [Date] = []
        var currentDate = startDate

        while currentDate <= endDate {
            dates.append(currentDate)
            currentDate = Calendar.current.date(byAdding: .day, value: 1, to: currentDate)!
        }

        return dates
    }

    private func hoursForDate(_ date: Date) -> Double {
        let startOfDay = Calendar.current.startOfDay(for: date)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!

        return sessions
            .filter { $0.startTime >= startOfDay && $0.startTime < endOfDay }
            .reduce(0) { $0 + $1.duration }
    }

    private func intensityColor(level: Int) -> Color {
        switch level {
        case 0: return Color.gray.opacity(0.1)
        case 1: return color.opacity(0.3)
        case 2: return color.opacity(0.5)
        case 3: return color.opacity(0.7)
        case 4: return color.opacity(0.9)
        default: return Color.gray.opacity(0.1)
        }
    }

    private func intensityLevel(hours: Double) -> Int {
        switch hours {
        case 0: return 0
        case 0..<0.5: return 1
        case 0.5..<1.5: return 2
        case 1.5..<3: return 3
        default: return 4
        }
    }
}

struct HeatmapCell: View {
    let date: Date
    let hours: Double
    let color: Color

    var body: some View {
        Rectangle()
            .fill(cellColor)
            .frame(width: 12, height: 12)
            .cornerRadius(2)
            .help(tooltipText)
    }

    private var cellColor: Color {
        let level = intensityLevel
        switch level {
        case 0: return Color.gray.opacity(0.1)
        case 1: return color.opacity(0.3)
        case 2: return color.opacity(0.5)
        case 3: return color.opacity(0.7)
        case 4: return color.opacity(0.9)
        default: return Color.gray.opacity(0.1)
        }
    }

    private var intensityLevel: Int {
        switch hours {
        case 0: return 0
        case 0..<0.5: return 1
        case 0.5..<1.5: return 2
        case 1.5..<3: return 3
        default: return 4
        }
    }

    private var tooltipText: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium

        if hours == 0 {
            return "\(formatter.string(from: date)): No activity"
        } else {
            return "\(formatter.string(from: date)): \(String(format: "%.1f", hours)) hours"
        }
    }
}

#Preview {
    CalendarHeatmapView(
        sessions: [],
        color: .blue
    )
    .padding()
}
