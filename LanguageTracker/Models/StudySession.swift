//
//  StudySession.swift
//  LanguageTracker
//
//  Model representing a single study session
//

import Foundation
import SwiftData

@Model
final class StudySession {
    var id: UUID
    var startTime: Date
    var endTime: Date?
    var duration: Double // in hours
    var skillType: SkillType
    var sessionType: SessionType
    var isActive: Bool

    var language: Language?
    @Relationship(deleteRule: .cascade) var journal: JournalEntry?

    init(
        language: Language,
        skillType: SkillType,
        sessionType: SessionType,
        startTime: Date = Date()
    ) {
        self.id = UUID()
        self.startTime = startTime
        self.skillType = skillType
        self.sessionType = sessionType
        self.isActive = true
        self.duration = 0
        self.language = language
    }

    func end() {
        self.endTime = Date()
        self.isActive = false
        self.duration = endTime!.timeIntervalSince(startTime) / 3600.0 // Convert to hours
    }

    var durationMinutes: Int {
        Int(duration * 60)
    }

    var durationFormatted: String {
        let hours = Int(duration)
        let minutes = Int((duration - Double(hours)) * 60)

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}

enum SessionType: String, Codable {
    case focusTimer = "Focus Timer"
    case activityLogger = "Activity Logger"

    var icon: String {
        switch self {
        case .focusTimer: return "timer"
        case .activityLogger: return "clock.fill"
        }
    }
}
