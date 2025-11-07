//
//  MascotView.swift
//  LanguageTracker
//
//  Cute Korean character mascot that celebrates your progress!
//

import SwiftUI

struct MascotView: View {
    let mascotStyle: String
    let emotion: MascotEmotion
    let size: MascotSize

    var body: some View {
        VStack(spacing: 8) {
            // Character
            ZStack {
                // Character body based on style
                switch mascotStyle {
                case "han":
                    HanCharacter(emotion: emotion)
                case "geul":
                    GeulCharacter(emotion: emotion)
                case "mal":
                    MalCharacter(emotion: emotion)
                default:
                    HanCharacter(emotion: emotion)
                }
            }
            .frame(width: size.dimension, height: size.dimension)

            // Speech bubble (optional)
            if let message = emotion.message {
                Text(message)
                    .font(.caption)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }
        }
    }
}

enum MascotEmotion {
    case happy
    case excited
    case celebrating
    case encouraging
    case sleeping
    case studying
    case thinking

    var message: String? {
        switch self {
        case .happy: return "Great work!"
        case .excited: return "Let's go! 🎉"
        case .celebrating: return "Amazing! 🌟"
        case .encouraging: return "Keep it up!"
        case .sleeping: return "Zzz..."
        case .studying: return "Focus time!"
        case .thinking: return "Hmm... 🤔"
        }
    }

    var faceExpression: (eyes: String, mouth: String) {
        switch self {
        case .happy: return ("^_^", "◡")
        case .excited: return ("✨", "○")
        case .celebrating: return ("★_★", "▽")
        case .encouraging: return ("•‿•", "◡")
        case .sleeping: return ("-_-", "~")
        case .studying: return ("◉_◉", "—")
        case .thinking: return ("⊙_⊙", "◠")
        }
    }
}

enum MascotSize {
    case small
    case medium
    case large

    var dimension: CGFloat {
        switch self {
        case .small: return 80
        case .medium: return 120
        case .large: return 180
        }
    }

    var fontSize: CGFloat {
        switch self {
        case .small: return 32
        case .medium: return 48
        case .large: return 72
        }
    }
}

// 한 (Han) - The main mascot
struct HanCharacter: View {
    let emotion: MascotEmotion

    var body: some View {
        ZStack {
            // Body
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 8) {
                // Korean character 한
                Text("한")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)

                // Face
                HStack(spacing: 12) {
                    Text(emotion.faceExpression.eyes)
                        .font(.caption)
                }

                Text(emotion.faceExpression.mouth)
                    .font(.caption)
            }

            // Accessories based on emotion
            if emotion == .celebrating {
                VStack {
                    HStack {
                        Text("🎉")
                        Spacer()
                        Text("✨")
                    }
                    Spacer()
                }
                .padding()
            }

            if emotion == .studying {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("📚")
                            .offset(x: -10, y: 10)
                    }
                }
            }
        }
    }
}

// 글 (Geul) - Reading/Writing focused mascot
struct GeulCharacter: View {
    let emotion: MascotEmotion

    var body: some View {
        ZStack {
            // Body
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [Color.green.opacity(0.8), Color.teal.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 8) {
                // Korean character 글
                Text("글")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)

                // Face
                HStack(spacing: 12) {
                    Text(emotion.faceExpression.eyes)
                        .font(.caption)
                }

                Text(emotion.faceExpression.mouth)
                    .font(.caption)

                // Reading glasses
                Text("👓")
                    .font(.caption2)
            }
        }
    }
}

// 말 (Mal) - Speaking focused mascot
struct MalCharacter: View {
    let emotion: MascotEmotion

    var body: some View {
        ZStack {
            // Body
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [Color.orange.opacity(0.8), Color.pink.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 8) {
                // Korean character 말
                Text("말")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)

                // Face
                HStack(spacing: 12) {
                    Text(emotion.faceExpression.eyes)
                        .font(.caption)
                }

                Text(emotion.faceExpression.mouth)
                    .font(.caption)

                // Microphone
                if emotion == .studying {
                    Text("🎤")
                        .font(.caption2)
                }
            }
        }
    }
}

// Preview helpers
#Preview("Happy Han") {
    MascotView(mascotStyle: "han", emotion: .happy, size: .large)
}

#Preview("Celebrating Geul") {
    MascotView(mascotStyle: "geul", emotion: .celebrating, size: .large)
}

#Preview("Studying Mal") {
    MascotView(mascotStyle: "mal", emotion: .studying, size: .large)
}
