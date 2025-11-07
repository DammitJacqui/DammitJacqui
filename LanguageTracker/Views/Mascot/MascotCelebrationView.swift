//
//  MascotCelebrationView.swift
//  LanguageTracker
//
//  Fullscreen celebration animation when milestones are achieved
//

import SwiftUI

struct MascotCelebrationView: View {
    let achievement: Achievement
    let mascotStyle: String
    @State private var isAnimating = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    achievement.color.opacity(0.3),
                    achievement.color.opacity(0.1)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Confetti effect
            if isAnimating {
                ConfettiView()
            }

            VStack(spacing: 32) {
                Spacer()

                // Mascot
                MascotView(mascotStyle: mascotStyle, emotion: .celebrating, size: .large)
                    .scaleEffect(isAnimating ? 1.2 : 0.8)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: isAnimating)

                // Achievement text
                VStack(spacing: 12) {
                    Text(achievement.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)

                    Text(achievement.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)

                    // Badge
                    Text(achievement.emoji)
                        .font(.system(size: 64))
                        .scaleEffect(isAnimating ? 1.0 : 0.5)
                        .animation(.spring(response: 0.8, dampingFraction: 0.5).delay(0.2), value: isAnimating)
                }
                .padding()

                Spacer()

                // Continue button
                Button {
                    dismiss()
                } label: {
                    Text("Awesome!")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(achievement.color)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 32)
                .opacity(isAnimating ? 1 : 0)
                .animation(.easeIn(duration: 0.5).delay(1.0), value: isAnimating)
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}

struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []

    var body: some View {
        ZStack {
            ForEach(confettiPieces) { piece in
                Text(piece.emoji)
                    .font(.title)
                    .position(x: piece.x, y: piece.y)
                    .opacity(piece.opacity)
            }
        }
        .onAppear {
            generateConfetti()
        }
    }

    private func generateConfetti() {
        let emojis = ["🎉", "✨", "⭐️", "🌟", "💫", "🎊"]

        for _ in 0..<30 {
            let piece = ConfettiPiece(
                emoji: emojis.randomElement()!,
                x: CGFloat.random(in: 0...400),
                y: CGFloat.random(in: -100...800),
                opacity: Double.random(in: 0.5...1.0)
            )
            confettiPieces.append(piece)
        }
    }
}

struct ConfettiPiece: Identifiable {
    let id = UUID()
    let emoji: String
    let x: CGFloat
    let y: CGFloat
    let opacity: Double
}

struct Achievement {
    let title: String
    let description: String
    let emoji: String
    let color: Color

    static let firstSession = Achievement(
        title: "First Session Complete!",
        description: "You've taken your first step on this language journey",
        emoji: "🎯",
        color: .blue
    )

    static let tenHours = Achievement(
        title: "10 Hours Milestone!",
        description: "Consistency is key. Keep going!",
        emoji: "⏰",
        color: .green
    )

    static let weekStreak = Achievement(
        title: "7 Day Streak!",
        description: "A week of consistent practice. Amazing!",
        emoji: "🔥",
        color: .orange
    )

    static let firstGoal = Achievement(
        title: "Goal Completed!",
        description: "You crushed your goal. Time for the next challenge!",
        emoji: "🏆",
        color: .purple
    )

    static let hundredHours = Achievement(
        title: "100 Hours!",
        description: "You're officially dedicated. This is huge!",
        emoji: "💯",
        color: .pink
    )
}

#Preview {
    MascotCelebrationView(achievement: .firstSession, mascotStyle: "han")
}
