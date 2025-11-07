//
//  OnboardingView.swift
//  LanguageTracker
//
//  Onboarding flow for new users
//

import SwiftUI

struct OnboardingView: View {
    @Binding var isOnboardingComplete: Bool
    @State private var currentPage = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            TabView(selection: $currentPage) {
                WelcomePage()
                    .tag(0)

                FeaturePage(
                    icon: "timer",
                    title: "Dual Timer System",
                    description: "Choose between Focus Timer for distraction-free study or Activity Logger for flexible tracking",
                    mascot: "한",
                    color: .blue
                )
                .tag(1)

                FeaturePage(
                    icon: "globe",
                    title: "Track Multiple Languages",
                    description: "Organize your polyglot journey with beautiful color themes and adorable Korean mascots",
                    mascot: "글",
                    color: .green
                )
                .tag(2)

                FeaturePage(
                    icon: "chart.bar.fill",
                    title: "Four Skill Categories",
                    description: "Balance your learning across Listening, Speaking, Reading, and Writing",
                    mascot: "말",
                    color: .orange
                )
                .tag(3)

                FeaturePage(
                    icon: "target",
                    title: "Set Goals & Celebrate",
                    description: "Create multiple goals, track your progress, and unlock achievements along the way",
                    mascot: "한",
                    color: .purple
                )
                .tag(4)

                FinalPage(isOnboardingComplete: $isOnboardingComplete)
                    .tag(5)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
        }
    }
}

struct WelcomePage: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Mascots
            HStack(spacing: 20) {
                MascotCircle(text: "한", color: .blue)
                MascotCircle(text: "글", color: .green)
                MascotCircle(text: "말", color: .orange)
            }

            VStack(spacing: 12) {
                Text("Welcome to")
                    .font(.title2)
                    .foregroundColor(.secondary)

                Text("LanguageTracker")
                    .font(.system(size: 42, weight: .bold))

                Text("Your polyglot journey starts here")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text("Swipe to continue →")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.bottom, 32)
        }
        .padding()
    }
}

struct FeaturePage: View {
    let icon: String
    let title: String
    let description: String
    let mascot: String
    let color: Color

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Mascot
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [color.opacity(0.8), color.opacity(0.4)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 140, height: 140)

                VStack(spacing: 8) {
                    Text(mascot)
                        .font(.system(size: 56, weight: .bold))
                        .foregroundColor(.white)

                    Image(systemName: icon)
                        .font(.title)
                        .foregroundColor(.white)
                }
            }

            VStack(spacing: 16) {
                Text(title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text(description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            Spacer()
        }
        .padding()
    }
}

struct FinalPage: View {
    @Binding var isOnboardingComplete: Bool

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            // Success icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.green.opacity(0.8), Color.blue.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 140, height: 140)

                Image(systemName: "checkmark")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(.white)
            }

            VStack(spacing: 16) {
                Text("You're All Set!")
                    .font(.title)
                    .fontWeight(.bold)

                Text("Start tracking your language learning journey and watch your progress grow")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            Spacer()

            Button {
                isOnboardingComplete = true
            } label: {
                Text("Get Started")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 32)
        }
        .padding()
    }
}

struct MascotCircle: View {
    let text: String
    let color: Color

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [color.opacity(0.8), color.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 80, height: 80)

            Text(text)
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
        }
    }
}

#Preview {
    OnboardingView(isOnboardingComplete: .constant(false))
}
