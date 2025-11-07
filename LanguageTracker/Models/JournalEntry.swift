//
//  JournalEntry.swift
//  LanguageTracker
//
//  Model representing a journal entry for a study session
//

import Foundation
import SwiftData

@Model
final class JournalEntry {
    var id: UUID
    var content: String
    var mood: MoodType
    var createdAt: Date
    var tags: [String]

    var session: StudySession?

    init(
        content: String,
        mood: MoodType = .neutral,
        tags: [String] = []
    ) {
        self.id = UUID()
        self.content = content
        self.mood = mood
        self.createdAt = Date()
        self.tags = tags
    }
}

enum MoodType: String, Codable, CaseIterable {
    case great = "Great"
    case good = "Good"
    case neutral = "Neutral"
    case challenging = "Challenging"
    case frustrated = "Frustrated"

    var emoji: String {
        switch self {
        case .great: return "🎉"
        case .good: return "😊"
        case .neutral: return "😐"
        case .challenging: return "🤔"
        case .frustrated: return "😤"
        }
    }

    var description: String {
        switch self {
        case .great: return "Crushing it!"
        case .good: return "Feeling good"
        case .neutral: return "Just okay"
        case .challenging: return "A bit tough"
        case .frustrated: return "Struggled today"
        }
    }
}
