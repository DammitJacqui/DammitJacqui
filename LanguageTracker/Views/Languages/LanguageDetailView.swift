//
//  LanguageDetailView.swift
//  LanguageTracker
//
//  Detailed view for a single language with stats and goals
//

import SwiftUI
import SwiftData
import Charts

struct LanguageDetailView: View {
    let language: Language

    @State private var showingAddGoal = false
    @State private var selectedTab: DetailTab = .overview

    enum DetailTab: String, CaseIterable {
        case overview = "Overview"
        case goals = "Goals"
        case history = "History"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 12) {
                    Text(language.nativeName.isEmpty ? language.name : language.nativeName)
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(language.accentColor)

                    if !language.nativeName.isEmpty {
                        Text(language.name)
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }

                    // Total Hours
                    VStack(spacing: 4) {
                        Text(String(format: "%.1f", language.totalHours))
                            .font(.system(size: 36, weight: .bold))
                        Text("Total Hours")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(language.accentColor.opacity(0.1))
                    .cornerRadius(12)
                }
                .padding()

                // Tab Picker
                Picker("View", selection: $selectedTab) {
                    ForEach(DetailTab.allCases, id: \.self) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                // Content based on selected tab
                switch selectedTab {
                case .overview:
                    OverviewTab(language: language)
                case .goals:
                    GoalsTab(language: language, showingAddGoal: $showingAddGoal)
                case .history:
                    HistoryTab(language: language)
                }
            }
            .padding(.bottom, 32)
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingAddGoal) {
            AddGoalView(language: language)
        }
    }
}

struct OverviewTab: View {
    let language: Language

    var body: some View {
        VStack(spacing: 20) {
            // Streak
            if language.currentStreak > 0 {
                HStack {
                    Image(systemName: "flame.fill")
                        .font(.title)
                        .foregroundColor(.orange)

                    VStack(alignment: .leading) {
                        Text("\(language.currentStreak) Day Streak!")
                            .font(.headline)
                        Text("Keep it going!")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Spacer()
                }
                .padding()
                .background(Color.orange.opacity(0.1))
                .cornerRadius(12)
                .padding(.horizontal)
            }

            // Skill Breakdown
            VStack(alignment: .leading, spacing: 12) {
                Text("Skill Distribution")
                    .font(.headline)
                    .padding(.horizontal)

                VStack(spacing: 16) {
                    ForEach(SkillType.allCases, id: \.self) { skill in
                        SkillProgressBar(
                            skill: skill,
                            hours: language.hoursForSkill(skill),
                            totalHours: language.totalHours,
                            color: skill.color
                        )
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
            }

            // This Week Stats
            VStack(alignment: .leading, spacing: 12) {
                Text("This Week")
                    .font(.headline)
                    .padding(.horizontal)

                HStack(spacing: 16) {
                    VStack {
                        Text(String(format: "%.1f", language.hoursThisWeek))
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Hours")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    if let target = language.targetHoursPerWeek {
                        VStack {
                            Text(String(format: "%.0f%%", (language.hoursThisWeek / target) * 100))
                                .font(.title)
                                .fontWeight(.bold)
                            Text("of Goal")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
            }

            // Calendar Heatmap
            if let sessions = language.sessions {
                CalendarHeatmapView(sessions: sessions, color: language.accentColor)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
        }
    }
}

struct SkillProgressBar: View {
    let skill: SkillType
    let hours: Double
    let totalHours: Double
    let color: Color

    var percentage: Double {
        guard totalHours > 0 else { return 0 }
        return hours / totalHours
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label(skill.rawValue, systemImage: skill.icon)
                    .font(.subheadline)
                    .fontWeight(.medium)

                Spacer()

                Text(String(format: "%.1f hrs", hours))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 8)
                        .cornerRadius(4)

                    Rectangle()
                        .fill(color)
                        .frame(width: geometry.size.width * percentage, height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(height: 8)
        }
    }
}

struct GoalsTab: View {
    let language: Language
    @Binding var showingAddGoal: Bool

    var activeGoals: [Goal] {
        language.goals?.filter { !$0.isCompleted } ?? []
    }

    var completedGoals: [Goal] {
        language.goals?.filter { $0.isCompleted } ?? []
    }

    var body: some View {
        VStack(spacing: 20) {
            // Add Goal Button
            Button {
                showingAddGoal = true
            } label: {
                Label("Add New Goal", systemImage: "plus.circle.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)

            // Active Goals
            if !activeGoals.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Active Goals")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(activeGoals) { goal in
                        GoalCard(goal: goal)
                    }
                }
            }

            // Completed Goals
            if !completedGoals.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Completed")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(completedGoals) { goal in
                        GoalCard(goal: goal)
                    }
                }
            }

            // Empty State
            if activeGoals.isEmpty && completedGoals.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "target")
                        .font(.system(size: 48))
                        .foregroundColor(.blue.opacity(0.5))

                    Text("No Goals Yet")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("Set a goal to stay motivated and track your progress")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(40)
            }
        }
    }
}

struct GoalCard: View {
    let goal: Goal

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(goal.title)
                        .font(.headline)

                    if let skill = goal.skillType {
                        Label(skill.rawValue, systemImage: skill.icon)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                if goal.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title2)
                }
            }

            // Progress Bar
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("\(goal.progressPercentage)%")
                        .font(.caption)
                        .fontWeight(.semibold)

                    Spacer()

                    Text("\(String(format: "%.1f", goal.currentHours)) / \(String(format: "%.1f", goal.targetHours)) hrs")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 8)
                            .cornerRadius(4)

                        Rectangle()
                            .fill(goal.isCompleted ? Color.green : Color.blue)
                            .frame(width: geometry.size.width * goal.progress, height: 8)
                            .cornerRadius(4)
                    }
                }
                .frame(height: 8)
            }

            // Deadline
            if let daysRemaining = goal.daysRemaining {
                HStack {
                    Image(systemName: goal.isOverdue ? "exclamationmark.triangle.fill" : "calendar")
                        .foregroundColor(goal.isOverdue ? .red : .secondary)

                    Text(goal.isOverdue ? "Overdue" : "\(daysRemaining) days left")
                        .font(.caption)
                        .foregroundColor(goal.isOverdue ? .red : .secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct HistoryTab: View {
    let language: Language

    var recentSessions: [StudySession] {
        language.sessions?.sorted(by: { $0.startTime > $1.startTime }).prefix(20) ?? []
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Sessions")
                .font(.headline)
                .padding(.horizontal)

            if recentSessions.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "clock")
                        .font(.system(size: 48))
                        .foregroundColor(.gray.opacity(0.5))

                    Text("No Sessions Yet")
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("Start a timer to log your first session")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(40)
            } else {
                ForEach(Array(recentSessions), id: \.id) { session in
                    SessionRow(session: session)
                }
            }
        }
    }
}

struct SessionRow: View {
    let session: StudySession

    var body: some View {
        HStack {
            // Skill Icon
            Image(systemName: session.skillType.icon)
                .font(.title3)
                .foregroundColor(session.skillType.color)
                .frame(width: 40, height: 40)
                .background(session.skillType.color.opacity(0.1))
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(session.skillType.rawValue)
                    .font(.headline)

                Text(session.startTime, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(session.durationFormatted)
                    .font(.headline)

                Label(session.sessionType.rawValue, systemImage: session.sessionType.icon)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}
