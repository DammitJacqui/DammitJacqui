//
//  ActivityLoggerView.swift
//  LanguageTracker
//
//  Simple start/stop timer for flexible activity logging
//

import SwiftUI
import SwiftData

struct ActivityLoggerView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var viewModel: TimerViewModel

    @State private var selectedLanguage: Language?
    @State private var selectedSkill: SkillType = .listening
    @State private var currentSession: StudySession?
    @State private var showingJournalSheet = false

    var body: some View {
        VStack(spacing: 32) {
            // Header
            VStack(spacing: 8) {
                Text("Activity Logger")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                if viewModel.isRunning {
                    Text("Session in progress")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            // Timer Display
            ZStack {
                Circle()
                    .fill(viewModel.isRunning ? Color.blue.opacity(0.1) : Color.gray.opacity(0.1))
                    .frame(width: 220, height: 220)

                VStack(spacing: 8) {
                    Text(viewModel.formattedTime)
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .foregroundColor(viewModel.isRunning ? .blue : .gray)

                    if let session = currentSession {
                        Label(session.skillType.rawValue, systemImage: session.skillType.icon)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Language & Skill Selection (only when not running)
            if !viewModel.isRunning {
                VStack(spacing: 16) {
                    // Skill Type Selector
                    VStack(alignment: .leading, spacing: 8) {
                        Text("What are you practicing?")
                            .font(.headline)

                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            ForEach(SkillType.allCases, id: \.self) { skill in
                                Button {
                                    selectedSkill = skill
                                } label: {
                                    VStack(spacing: 8) {
                                        Image(systemName: skill.icon)
                                            .font(.title2)
                                        Text(skill.rawValue)
                                            .font(.caption)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        selectedSkill == skill ?
                                        skill.color.opacity(0.2) :
                                        Color(.systemGray6)
                                    )
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(
                                                selectedSkill == skill ? skill.color : Color.clear,
                                                lineWidth: 2
                                            )
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }

            Spacer()

            // Control Buttons
            VStack(spacing: 12) {
                if viewModel.isRunning {
                    Button {
                        endSession()
                    } label: {
                        Label("End Session", systemImage: "stop.circle.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }

                    Button {
                        if viewModel.isPaused {
                            viewModel.resumeTimer()
                        } else {
                            viewModel.pauseTimer()
                        }
                    } label: {
                        Label(
                            viewModel.isPaused ? "Resume" : "Pause",
                            systemImage: viewModel.isPaused ? "play.circle.fill" : "pause.circle.fill"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(viewModel.isPaused ? Color.green : Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                } else {
                    Button {
                        startSession()
                    } label: {
                        Label("Start Session", systemImage: "play.circle.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .disabled(selectedLanguage == nil)
                }
            }
        }
        .padding()
        .sheet(isPresented: $showingJournalSheet) {
            if let session = currentSession {
                JournalEntryView(session: session)
            }
        }
    }

    private func startSession() {
        guard let language = selectedLanguage else { return }

        let session = StudySession(
            language: language,
            skillType: selectedSkill,
            sessionType: .activityLogger
        )

        modelContext.insert(session)
        currentSession = session
        viewModel.startActivityLogger()
    }

    private func endSession() {
        _ = viewModel.stopTimer()

        if let session = currentSession {
            session.end()
            try? modelContext.save()

            // Show journal entry sheet
            showingJournalSheet = true
        }

        currentSession = nil
    }
}
