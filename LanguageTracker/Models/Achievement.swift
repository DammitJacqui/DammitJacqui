//
//  Achievement.swift
//  LanguageTracker
//
//  Achievement and badge system for gamification
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class UserAchievement {
    var id: UUID
    var achievementType: String
    var unlockedAt: Date
    var progress: Double // 0.0 to 1.0
    var isUnlocked: Bool

    init(achievementType: String) {
        self.id = UUID()
        self.achievementType = achievementType
        self.unlockedAt = Date()
        self.progress = 0.0
        self.isUnlocked = false
    }

    func unlock() {
        self.isUnlocked = true
        self.progress = 1.0
        self.unlockedAt = Date()
    }
}

enum AchievementCategory: String, CaseIterable {
    case milestones = "Milestones"
    case streaks = "Streaks"
    case skills = "Skills"
    case dedication = "Dedication"
    case social = "Social"

    var icon: String {
        switch self {
        case .milestones: return "flag.fill"
        case .streaks: return "flame.fill"
        case .skills: return "star.fill"
        case .dedication: return "heart.fill"
        case .social: return "person.2.fill"
        }
    }

    var color: Color {
        switch self {
        case .milestones: return .blue
        case .streaks: return .orange
        case .skills: return .purple
        case .dedication: return .pink
        case .social: return .green
        }
    }
}

struct AchievementDefinition: Identifiable {
    let id: String
    let title: String
    let description: String
    let category: AchievementCategory
    let emoji: String
    let requirement: Double
    let secret: Bool

    // Predefined achievements
    static let all: [AchievementDefinition] = [
        // Milestones
        AchievementDefinition(
            id: "first_session",
            title: "First Steps",
            description: "Complete your first study session",
            category: .milestones,
            emoji: "🎯",
            requirement: 1,
            secret: false
        ),
        AchievementDefinition(
            id: "ten_hours",
            title: "Decathlon",
            description: "Log 10 hours in a single language",
            category: .milestones,
            emoji: "⏰",
            requirement: 10,
            secret: false
        ),
        AchievementDefinition(
            id: "fifty_hours",
            title: "Half Century",
            description: "Reach 50 hours in a language",
            category: .milestones,
            emoji: "🌟",
            requirement: 50,
            secret: false
        ),
        AchievementDefinition(
            id: "hundred_hours",
            title: "Centurion",
            description: "Achieve 100 hours in a language",
            category: .milestones,
            emoji: "💯",
            requirement: 100,
            secret: false
        ),
        AchievementDefinition(
            id: "five_hundred_hours",
            title: "Dedicated Scholar",
            description: "Log 500 hours in a language",
            category: .milestones,
            emoji: "🎓",
            requirement: 500,
            secret: false
        ),
        AchievementDefinition(
            id: "thousand_hours",
            title: "Master Polyglot",
            description: "Reach 1000 hours in a language",
            category: .milestones,
            emoji: "👑",
            requirement: 1000,
            secret: false
        ),

        // Streaks
        AchievementDefinition(
            id: "week_streak",
            title: "Week Warrior",
            description: "Study for 7 days in a row",
            category: .streaks,
            emoji: "🔥",
            requirement: 7,
            secret: false
        ),
        AchievementDefinition(
            id: "month_streak",
            title: "Monthly Marathon",
            description: "Study for 30 days in a row",
            category: .streaks,
            emoji: "🌙",
            requirement: 30,
            secret: false
        ),
        AchievementDefinition(
            id: "hundred_day_streak",
            title: "Unstoppable",
            description: "Study for 100 days in a row",
            category: .streaks,
            emoji: "⚡",
            requirement: 100,
            secret: false
        ),
        AchievementDefinition(
            id: "year_streak",
            title: "Legend",
            description: "Study for 365 days in a row",
            category: .streaks,
            emoji: "🏆",
            requirement: 365,
            secret: false
        ),

        // Skills
        AchievementDefinition(
            id: "balanced_learner",
            title: "Balanced Learner",
            description: "Log at least 10 hours in each skill",
            category: .skills,
            emoji: "⚖️",
            requirement: 10,
            secret: false
        ),
        AchievementDefinition(
            id: "listening_master",
            title: "Listening Master",
            description: "Complete 100 hours of listening practice",
            category: .skills,
            emoji: "🎧",
            requirement: 100,
            secret: false
        ),
        AchievementDefinition(
            id: "speaking_pro",
            title: "Speaking Pro",
            description: "Complete 100 hours of speaking practice",
            category: .skills,
            emoji: "🗣️",
            requirement: 100,
            secret: false
        ),
        AchievementDefinition(
            id: "reading_champion",
            title: "Reading Champion",
            description: "Complete 100 hours of reading",
            category: .skills,
            emoji: "📚",
            requirement: 100,
            secret: false
        ),
        AchievementDefinition(
            id: "writing_expert",
            title: "Writing Expert",
            description: "Complete 100 hours of writing practice",
            category: .skills,
            emoji: "✍️",
            requirement: 100,
            secret: false
        ),

        // Dedication
        AchievementDefinition(
            id: "early_bird",
            title: "Early Bird",
            description: "Study before 7 AM (10 times)",
            category: .dedication,
            emoji: "🌅",
            requirement: 10,
            secret: false
        ),
        AchievementDefinition(
            id: "night_owl",
            title: "Night Owl",
            description: "Study after 10 PM (10 times)",
            category: .dedication,
            emoji: "🦉",
            requirement: 10,
            secret: false
        ),
        AchievementDefinition(
            id: "weekend_warrior",
            title: "Weekend Warrior",
            description: "Study on 20 weekends",
            category: .dedication,
            emoji: "🎉",
            requirement: 20,
            secret: false
        ),
        AchievementDefinition(
            id: "marathon_session",
            title: "Marathon Session",
            description: "Complete a 3+ hour study session",
            category: .dedication,
            emoji: "💪",
            requirement: 3,
            secret: false
        ),
        AchievementDefinition(
            id: "consistency_king",
            title: "Consistency King",
            description: "Study every day for a month",
            category: .dedication,
            emoji: "👑",
            requirement: 30,
            secret: false
        ),

        // Social & Goals
        AchievementDefinition(
            id: "first_goal",
            title: "Goal Getter",
            description: "Complete your first goal",
            category: .social,
            emoji: "🎯",
            requirement: 1,
            secret: false
        ),
        AchievementDefinition(
            id: "five_goals",
            title: "Overachiever",
            description: "Complete 5 goals",
            category: .social,
            emoji: "🌟",
            requirement: 5,
            secret: false
        ),
        AchievementDefinition(
            id: "polyglot",
            title: "Polyglot",
            description: "Study 3 different languages",
            category: .social,
            emoji: "🌍",
            requirement: 3,
            secret: false
        ),
        AchievementDefinition(
            id: "hyperpolyglot",
            title: "Hyperpolyglot",
            description: "Study 5+ different languages",
            category: .social,
            emoji: "🌏",
            requirement: 5,
            secret: false
        ),

        // Secret Achievements
        AchievementDefinition(
            id: "midnight_scholar",
            title: "Midnight Scholar",
            description: "Study at exactly midnight",
            category: .dedication,
            emoji: "🌃",
            requirement: 1,
            secret: true
        ),
        AchievementDefinition(
            id: "new_year_resolution",
            title: "New Year Resolution",
            description: "Study on January 1st",
            category: .dedication,
            emoji: "🎊",
            requirement: 1,
            secret: true
        ),
        AchievementDefinition(
            id: "lucky_seven",
            title: "Lucky Seven",
            description: "Complete exactly 7.77 hours in a day",
            category: .dedication,
            emoji: "🍀",
            requirement: 7.77,
            secret: true
        ),
    ]

    static func find(by id: String) -> AchievementDefinition? {
        all.first { $0.id == id }
    }

    static func byCategory(_ category: AchievementCategory) -> [AchievementDefinition] {
        all.filter { $0.category == category }
    }
}

// Achievement checker service
class AchievementService {
    static func checkAchievements(for language: Language, allLanguages: [Language]) -> [AchievementDefinition] {
        var unlocked: [AchievementDefinition] = []

        // Check milestone achievements
        if language.totalHours >= 1 {
            if let achievement = AchievementDefinition.find(by: "first_session") {
                unlocked.append(achievement)
            }
        }
        if language.totalHours >= 10 {
            if let achievement = AchievementDefinition.find(by: "ten_hours") {
                unlocked.append(achievement)
            }
        }
        if language.totalHours >= 50 {
            if let achievement = AchievementDefinition.find(by: "fifty_hours") {
                unlocked.append(achievement)
            }
        }
        if language.totalHours >= 100 {
            if let achievement = AchievementDefinition.find(by: "hundred_hours") {
                unlocked.append(achievement)
            }
        }
        if language.totalHours >= 500 {
            if let achievement = AchievementDefinition.find(by: "five_hundred_hours") {
                unlocked.append(achievement)
            }
        }
        if language.totalHours >= 1000 {
            if let achievement = AchievementDefinition.find(by: "thousand_hours") {
                unlocked.append(achievement)
            }
        }

        // Check streak achievements
        if language.currentStreak >= 7 {
            if let achievement = AchievementDefinition.find(by: "week_streak") {
                unlocked.append(achievement)
            }
        }
        if language.currentStreak >= 30 {
            if let achievement = AchievementDefinition.find(by: "month_streak") {
                unlocked.append(achievement)
            }
        }
        if language.currentStreak >= 100 {
            if let achievement = AchievementDefinition.find(by: "hundred_day_streak") {
                unlocked.append(achievement)
            }
        }
        if language.currentStreak >= 365 {
            if let achievement = AchievementDefinition.find(by: "year_streak") {
                unlocked.append(achievement)
            }
        }

        // Check skill achievements
        let skillHours = [
            language.hoursForSkill(.listening),
            language.hoursForSkill(.speaking),
            language.hoursForSkill(.reading),
            language.hoursForSkill(.writing)
        ]

        if skillHours.allSatisfy({ $0 >= 10 }) {
            if let achievement = AchievementDefinition.find(by: "balanced_learner") {
                unlocked.append(achievement)
            }
        }

        if language.hoursForSkill(.listening) >= 100 {
            if let achievement = AchievementDefinition.find(by: "listening_master") {
                unlocked.append(achievement)
            }
        }
        if language.hoursForSkill(.speaking) >= 100 {
            if let achievement = AchievementDefinition.find(by: "speaking_pro") {
                unlocked.append(achievement)
            }
        }
        if language.hoursForSkill(.reading) >= 100 {
            if let achievement = AchievementDefinition.find(by: "reading_champion") {
                unlocked.append(achievement)
            }
        }
        if language.hoursForSkill(.writing) >= 100 {
            if let achievement = AchievementDefinition.find(by: "writing_expert") {
                unlocked.append(achievement)
            }
        }

        // Check polyglot achievements
        if allLanguages.count >= 3 {
            if let achievement = AchievementDefinition.find(by: "polyglot") {
                unlocked.append(achievement)
            }
        }
        if allLanguages.count >= 5 {
            if let achievement = AchievementDefinition.find(by: "hyperpolyglot") {
                unlocked.append(achievement)
            }
        }

        return unlocked
    }
}
