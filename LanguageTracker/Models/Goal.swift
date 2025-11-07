//
//  Goal.swift
//  LanguageTracker
//
//  Model representing a learning goal
//

import Foundation
import SwiftData

@Model
final class Goal {
    var id: UUID
    var title: String
    var goalDescription: String
    var targetHours: Double
    var currentHours: Double
    var deadline: Date?
    var skillType: SkillType?
    var isCompleted: Bool
    var createdAt: Date

    var language: Language?

    init(
        title: String,
        description: String = "",
        targetHours: Double,
        deadline: Date? = nil,
        skillType: SkillType? = nil,
        language: Language
    ) {
        self.id = UUID()
        self.title = title
        self.goalDescription = description
        self.targetHours = targetHours
        self.currentHours = 0
        self.deadline = deadline
        self.skillType = skillType
        self.isCompleted = false
        self.createdAt = Date()
        self.language = language
    }

    var progress: Double {
        min(currentHours / targetHours, 1.0)
    }

    var progressPercentage: Int {
        Int(progress * 100)
    }

    var isOverdue: Bool {
        guard let deadline = deadline else { return false }
        return Date() > deadline && !isCompleted
    }

    var daysRemaining: Int? {
        guard let deadline = deadline else { return nil }
        return Calendar.current.dateComponents([.day], from: Date(), to: deadline).day
    }
}
