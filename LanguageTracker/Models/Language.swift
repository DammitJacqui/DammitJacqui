//
//  Language.swift
//  LanguageTracker
//
//  Model representing a language being learned
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Language {
    var id: UUID
    var name: String
    var nativeName: String // e.g., "한국어" for Korean
    var colorHex: String // Accent color for this language
    var mascotStyle: String // Which character variant to use
    var createdAt: Date
    var targetHoursPerWeek: Double?

    @Relationship(deleteRule: .cascade) var sessions: [StudySession]?
    @Relationship(deleteRule: .cascade) var goals: [Goal]?

    init(
        name: String,
        nativeName: String = "",
        colorHex: String = "#FF6B6B",
        mascotStyle: String = "han"
    ) {
        self.id = UUID()
        self.name = name
        self.nativeName = nativeName
        self.colorHex = colorHex
        self.mascotStyle = mascotStyle
        self.createdAt = Date()
        self.sessions = []
        self.goals = []
    }

    var accentColor: Color {
        Color(hex: colorHex) ?? .blue
    }

    // Computed statistics
    var totalHours: Double {
        sessions?.reduce(0) { $0 + $1.duration } ?? 0
    }

    var hoursThisWeek: Double {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        return sessions?
            .filter { $0.startTime >= weekAgo }
            .reduce(0) { $0 + $1.duration } ?? 0
    }

    func hoursForSkill(_ skill: SkillType) -> Double {
        sessions?
            .filter { $0.skillType == skill }
            .reduce(0) { $0 + $1.duration } ?? 0
    }

    var currentStreak: Int {
        guard let sessions = sessions?.sorted(by: { $0.startTime > $1.startTime }) else {
            return 0
        }

        var streak = 0
        var currentDate = Calendar.current.startOfDay(for: Date())

        for session in sessions {
            let sessionDate = Calendar.current.startOfDay(for: session.startTime)
            let daysDiff = Calendar.current.dateComponents([.day], from: sessionDate, to: currentDate).day ?? 0

            if daysDiff == streak {
                streak += 1
                currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!
            } else if daysDiff > streak {
                break
            }
        }

        return streak
    }
}

enum SkillType: String, Codable, CaseIterable {
    case listening = "Listening"
    case speaking = "Speaking"
    case reading = "Reading"
    case writing = "Writing"

    var icon: String {
        switch self {
        case .listening: return "headphones"
        case .speaking: return "mic.fill"
        case .reading: return "book.fill"
        case .writing: return "pencil"
        }
    }

    var color: Color {
        switch self {
        case .listening: return .purple
        case .speaking: return .orange
        case .reading: return .blue
        case .writing: return .green
        }
    }
}

// Color extension for hex support
extension Color {
    init?(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            return nil
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
