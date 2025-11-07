//
//  AchievementsView.swift
//  LanguageTracker
//
//  Display and celebrate user achievements
//

import SwiftUI
import SwiftData

struct AchievementsView: View {
    @Query(sort: \Language.createdAt) private var languages: [Language]
    @State private var selectedCategory: AchievementCategory = .milestones

    var unlockedAchievements: [AchievementDefinition] {
        var unlocked: Set<String> = []

        for language in languages {
            let achievements = AchievementService.checkAchievements(for: language, allLanguages: languages)
            achievements.forEach { unlocked.insert($0.id) }
        }

        return AchievementDefinition.all.filter { unlocked.contains($0.id) }
    }

    var totalAchievements: Int {
        AchievementDefinition.all.filter { !$0.secret }.count
    }

    var completionPercentage: Int {
        guard totalAchievements > 0 else { return 0 }
        return Int((Double(unlockedAchievements.count) / Double(totalAchievements)) * 100)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Progress header
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .stroke(Color.gray.opacity(0.2), lineWidth: 12)
                                .frame(width: 120, height: 120)

                            Circle()
                                .trim(from: 0, to: Double(completionPercentage) / 100)
                                .stroke(
                                    LinearGradient(
                                        colors: [.blue, .purple],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                                )
                                .frame(width: 120, height: 120)
                                .rotationEffect(.degrees(-90))

                            VStack(spacing: 2) {
                                Text("\(unlockedAchievements.count)")
                                    .font(.system(size: 36, weight: .bold))

                                Text("/ \(totalAchievements)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Text("\(completionPercentage)% Complete")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                    .padding()

                    // Category picker
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(AchievementCategory.allCases, id: \.self) { category in
                                CategoryButton(
                                    category: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Achievements grid
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(achievementsForSelectedCategory) { achievement in
                            AchievementCard(
                                achievement: achievement,
                                isUnlocked: unlockedAchievements.contains(where: { $0.id == achievement.id })
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Achievements")
        }
    }

    var achievementsForSelectedCategory: [AchievementDefinition] {
        AchievementDefinition.byCategory(selectedCategory)
            .filter { !$0.secret || unlockedAchievements.contains(where: { $0.id == $0.id }) }
    }
}

struct CategoryButton: View {
    let category: AchievementCategory
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: category.icon)
                    .font(.caption)

                Text(category.rawValue)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                isSelected ?
                category.color.opacity(0.2) :
                Color(.systemGray6)
            )
            .foregroundColor(isSelected ? category.color : .primary)
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(isSelected ? category.color : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct AchievementCard: View {
    let achievement: AchievementDefinition
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: 12) {
            // Badge
            ZStack {
                Circle()
                    .fill(
                        isUnlocked ?
                        LinearGradient(
                            colors: [achievement.category.color.opacity(0.8), achievement.category.color.opacity(0.4)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        LinearGradient(
                            colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.1)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 70, height: 70)

                if isUnlocked {
                    Text(achievement.emoji)
                        .font(.system(size: 36))
                } else {
                    Image(systemName: "lock.fill")
                        .font(.title)
                        .foregroundColor(.gray)
                }
            }

            // Info
            VStack(spacing: 4) {
                Text(achievement.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(isUnlocked ? .primary : .secondary)

                Text(isUnlocked ? achievement.description : "???")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .opacity(isUnlocked ? 1.0 : 0.6)
    }
}

#Preview {
    AchievementsView()
}
