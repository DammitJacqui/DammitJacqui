//
//  FocusTimerView.swift
//  LanguageTracker
//
//  Pomodoro-style focus timer with optional app blocking
//

import SwiftUI

struct FocusTimerView: View {
    @Bindable var viewModel: TimerViewModel
    @State private var selectedDuration: Int = 1500 // 25 minutes
    @State private var enableAppBlocking: Bool = false
    @State private var selectedLanguage: Language?
    @State private var selectedSkill: SkillType = .reading

    let durations: [(String, Int)] = [
        ("15 min", 900),
        ("25 min", 1500),
        ("45 min", 2700),
        ("60 min", 3600)
    ]

    var body: some View {
        VStack(spacing: 24) {
            // Header
            Text(viewModel.isBreak ? "Break Time!" : "Focus Mode")
                .font(.largeTitle)
                .fontWeight(.bold)

            // Timer Circle
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 20)
                    .frame(width: 250, height: 250)

                Circle()
                    .trim(from: 0, to: viewModel.progressPercentage)
                    .stroke(
                        viewModel.isBreak ? Color.green : Color.blue,
                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
                    )
                    .frame(width: 250, height: 250)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear, value: viewModel.progressPercentage)

                VStack {
                    Text(viewModel.formattedTime)
                        .font(.system(size: 48, weight: .bold, design: .rounded))

                    if !viewModel.isRunning {
                        Text("Ready to focus?")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Settings (only show when not running)
            if !viewModel.isRunning {
                VStack(spacing: 16) {
                    // Duration Picker
                    HStack {
                        Text("Duration:")
                            .fontWeight(.medium)

                        Spacer()

                        Picker("Duration", selection: $selectedDuration) {
                            ForEach(durations, id: \.1) { duration in
                                Text(duration.0).tag(duration.1)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    // Skill Type Picker
                    HStack {
                        Text("Skill:")
                            .fontWeight(.medium)

                        Spacer()

                        Picker("Skill", selection: $selectedSkill) {
                            ForEach(SkillType.allCases, id: \.self) { skill in
                                Label(skill.rawValue, systemImage: skill.icon)
                                    .tag(skill)
                            }
                        }
                        .pickerStyle(.menu)
                    }

                    // App Blocking Toggle
                    Toggle("Block other apps", isOn: $enableAppBlocking)
                        .tint(.blue)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }

            // Control Buttons
            HStack(spacing: 20) {
                if viewModel.isRunning {
                    if viewModel.isPaused {
                        Button {
                            viewModel.resumeTimer()
                        } label: {
                            Label("Resume", systemImage: "play.fill")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    } else {
                        Button {
                            viewModel.pauseTimer()
                        } label: {
                            Label("Pause", systemImage: "pause.fill")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }

                    Button {
                        _ = viewModel.stopTimer()
                    } label: {
                        Label("Stop", systemImage: "stop.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                } else {
                    Button {
                        viewModel.startFocusTimer(
                            duration: selectedDuration,
                            blockApps: enableAppBlocking
                        )
                    } label: {
                        Label("Start Focus", systemImage: "timer")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
            }
        }
        .padding()
    }
}
