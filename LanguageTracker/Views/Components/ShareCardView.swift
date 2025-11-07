//
//  ShareCardView.swift
//  LanguageTracker
//
//  Beautiful shareable progress cards for social media
//

import SwiftUI

struct ShareCardView: View {
    let language: Language
    let timeframe: ShareTimeframe

    enum ShareTimeframe {
        case week
        case month
        case allTime

        var title: String {
            switch self {
            case .week: return "This Week"
            case .month: return "This Month"
            case .allTime: return "All Time"
            }
        }
    }

    var hours: Double {
        switch timeframe {
        case .week: return language.hoursThisWeek
        case .month: return language.totalHours // TODO: Calculate month hours
        case .allTime: return language.totalHours
        }
    }

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    language.accentColor.opacity(0.8),
                    language.accentColor.opacity(0.4)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 24) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(language.name)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text(timeframe.title)
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }

                    Spacer()

                    // Mascot
                    MascotView(mascotStyle: language.mascotStyle, emotion: .celebrating, size: .small)
                }

                // Main stat
                VStack(spacing: 8) {
                    Text(String(format: "%.1f", hours))
                        .font(.system(size: 64, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    Text("Hours Studied")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.9))
                }

                // Skill breakdown
                HStack(spacing: 12) {
                    ForEach(SkillType.allCases, id: \.self) { skill in
                        VStack(spacing: 4) {
                            Image(systemName: skill.icon)
                                .foregroundColor(.white)

                            Text(String(format: "%.0f", language.hoursForSkill(skill)))
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(8)
                    }
                }

                // Streak badge
                if language.currentStreak > 0 {
                    HStack {
                        Image(systemName: "flame.fill")
                            .foregroundColor(.orange)
                        Text("\(language.currentStreak) day streak!")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.2))
                    .cornerRadius(20)
                }

                Spacer()

                // Footer
                Text("LanguageTracker")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
            }
            .padding(32)
        }
        .frame(width: 400, height: 600)
        .cornerRadius(24)
    }
}

#Preview {
    ShareCardView(
        language: Language(name: "Korean", nativeName: "한국어", colorHex: "#5C7CFA", mascotStyle: "han"),
        timeframe: .week
    )
}
