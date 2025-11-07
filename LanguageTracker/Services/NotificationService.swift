//
//  NotificationService.swift
//  LanguageTracker
//
//  Handle study reminders, streak warnings, and goal notifications
//

import Foundation
import UserNotifications
import SwiftUI

class NotificationService: ObservableObject {
    static let shared = NotificationService()

    @Published var isAuthorized: Bool = false

    init() {
        checkAuthorizationStatus()
    }

    // MARK: - Authorization

    func requestAuthorization() async -> Bool {
        do {
            let granted = try await UNUserNotificationCenter.current().requestAuthorization(
                options: [.alert, .sound, .badge]
            )
            await MainActor.run {
                self.isAuthorized = granted
            }
            return granted
        } catch {
            print("Error requesting notification authorization: \(error)")
            return false
        }
    }

    func checkAuthorizationStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.isAuthorized = settings.authorizationStatus == .authorized
            }
        }
    }

    // MARK: - Daily Study Reminders

    func scheduleDailyReminder(at hour: Int, minute: Int) {
        let content = UNMutableNotificationContent()
        content.title = "Time to Study! 📚"
        content.body = "Your language skills are waiting for you. Let's practice!"
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "DAILY_REMINDER"

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

        let request = UNNotificationRequest(
            identifier: "daily-reminder",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling daily reminder: \(error)")
            }
        }
    }

    func cancelDailyReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["daily-reminder"])
    }

    // MARK: - Streak Warnings

    func scheduleStreakWarning(currentStreak: Int, for language: Language) {
        // Only schedule if streak is 3+ days
        guard currentStreak >= 3 else { return }

        let content = UNMutableNotificationContent()
        content.title = "Don't Break Your Streak! 🔥"
        content.body = "You have a \(currentStreak)-day streak in \(language.name). Study today to keep it going!"
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "STREAK_WARNING"

        // Schedule for 8 PM if not studied today
        var dateComponents = DateComponents()
        dateComponents.hour = 20
        dateComponents.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)

        let request = UNNotificationRequest(
            identifier: "streak-warning-\(language.id.uuidString)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling streak warning: \(error)")
            }
        }
    }

    // MARK: - Goal Notifications

    func scheduleGoalMilestone(goal: Goal, progress: Int) {
        let milestones = [25, 50, 75, 90]

        guard milestones.contains(progress) else { return }

        let content = UNMutableNotificationContent()
        content.title = "Goal Progress: \(progress)%! 🎯"
        content.body = "You're \(progress)% of the way to '\(goal.title)'. Keep going!"
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "GOAL_MILESTONE"

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)

        let request = UNNotificationRequest(
            identifier: "goal-milestone-\(goal.id.uuidString)-\(progress)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling goal milestone: \(error)")
            }
        }
    }

    func scheduleGoalDeadline(goal: Goal) {
        guard let deadline = goal.deadline,
              deadline > Date() else { return }

        let threeDaysBefore = Calendar.current.date(byAdding: .day, value: -3, to: deadline)!
        let oneDayBefore = Calendar.current.date(byAdding: .day, value: -1, to: deadline)!

        // 3 days before deadline
        if threeDaysBefore > Date() {
            scheduleGoalDeadlineNotification(
                goal: goal,
                date: threeDaysBefore,
                message: "3 days left to complete '\(goal.title)'!"
            )
        }

        // 1 day before deadline
        if oneDayBefore > Date() {
            scheduleGoalDeadlineNotification(
                goal: goal,
                date: oneDayBefore,
                message: "Tomorrow is the deadline for '\(goal.title)'. You can do it!"
            )
        }
    }

    private func scheduleGoalDeadlineNotification(goal: Goal, date: Date, message: String) {
        let content = UNMutableNotificationContent()
        content.title = "Goal Deadline Approaching! ⏰"
        content.body = message
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "GOAL_DEADLINE"

        let dateComponents = Calendar.current.dateComponents([.year, .month, .day, .hour], from: date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)

        let request = UNNotificationRequest(
            identifier: "goal-deadline-\(goal.id.uuidString)-\(date.timeIntervalSince1970)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling goal deadline: \(error)")
            }
        }
    }

    // MARK: - Achievement Unlocked

    func sendAchievementNotification(achievement: AchievementDefinition) {
        let content = UNMutableNotificationContent()
        content.title = "Achievement Unlocked! \(achievement.emoji)"
        content.body = "\(achievement.title): \(achievement.description)"
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "ACHIEVEMENT"

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)

        let request = UNNotificationRequest(
            identifier: "achievement-\(achievement.id)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error sending achievement notification: \(error)")
            }
        }
    }

    // MARK: - Focus Timer Complete

    func sendTimerCompleteNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Focus Session Complete! ✅"
        content.body = "Great work! Time for a break."
        content.sound = .default
        content.badge = 1
        content.categoryIdentifier = "TIMER_COMPLETE"

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)

        let request = UNNotificationRequest(
            identifier: "timer-complete-\(Date().timeIntervalSince1970)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error sending timer complete notification: \(error)")
            }
        }
    }

    // MARK: - Motivational Messages

    func sendMotivationalMessage() {
        let messages = [
            "You're doing amazing! Keep up the great work! 🌟",
            "Every minute counts. You're making progress! 💪",
            "Your dedication is inspiring! Keep going! 🚀",
            "Learning a language is a journey. Enjoy every step! 🎯",
            "Consistency beats intensity. You've got this! 🔥"
        ]

        let content = UNMutableNotificationContent()
        content.title = "Keep Going! 💫"
        content.body = messages.randomElement()!
        content.sound = .default
        content.categoryIdentifier = "MOTIVATION"

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)

        let request = UNNotificationRequest(
            identifier: "motivation-\(Date().timeIntervalSince1970)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error sending motivational message: \(error)")
            }
        }
    }

    // MARK: - Utility

    func clearAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().removeAllDeliveredNotifications()
        UNUserNotificationCenter.current().setBadgeCount(0)
    }

    func getPendingNotifications() async -> [UNNotificationRequest] {
        await UNUserNotificationCenter.current().pendingNotificationRequests()
    }
}

// MARK: - Notification Categories

extension NotificationService {
    func setupNotificationCategories() {
        let dailyReminderCategory = UNNotificationCategory(
            identifier: "DAILY_REMINDER",
            actions: [
                UNNotificationAction(
                    identifier: "START_SESSION",
                    title: "Start Session",
                    options: .foreground
                ),
                UNNotificationAction(
                    identifier: "SNOOZE",
                    title: "Remind Me Later",
                    options: []
                )
            ],
            intentIdentifiers: [],
            options: []
        )

        let streakWarningCategory = UNNotificationCategory(
            identifier: "STREAK_WARNING",
            actions: [
                UNNotificationAction(
                    identifier: "START_SESSION",
                    title: "Study Now",
                    options: .foreground
                )
            ],
            intentIdentifiers: [],
            options: []
        )

        UNUserNotificationCenter.current().setNotificationCategories([
            dailyReminderCategory,
            streakWarningCategory
        ])
    }
}
