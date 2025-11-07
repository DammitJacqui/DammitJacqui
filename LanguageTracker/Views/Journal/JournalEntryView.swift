//
//  JournalEntryView.swift
//  LanguageTracker
//
//  View for adding journal entries to study sessions
//

import SwiftUI
import SwiftData

struct JournalEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let session: StudySession

    @State private var journalText: String = ""
    @State private var selectedMood: MoodType = .neutral
    @State private var tags: String = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Session Summary
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Session Summary")
                            .font(.headline)

                        HStack {
                            Label(session.skillType.rawValue, systemImage: session.skillType.icon)
                            Spacer()
                            Text(session.durationFormatted)
                                .fontWeight(.semibold)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }

                    // Mood Selection
                    VStack(alignment: .leading, spacing: 12) {
                        Text("How did it go?")
                            .font(.headline)

                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            ForEach(MoodType.allCases, id: \.self) { mood in
                                Button {
                                    selectedMood = mood
                                } label: {
                                    VStack(spacing: 4) {
                                        Text(mood.emoji)
                                            .font(.title)
                                        Text(mood.rawValue)
                                            .font(.caption)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(
                                        selectedMood == mood ?
                                        Color.blue.opacity(0.2) :
                                        Color(.systemGray6)
                                    )
                                    .cornerRadius(8)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(
                                                selectedMood == mood ? Color.blue : Color.clear,
                                                lineWidth: 2
                                            )
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    // Journal Text
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Notes & Reflections")
                            .font(.headline)

                        TextEditor(text: $journalText)
                            .frame(minHeight: 150)
                            .padding(8)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )

                        Text("What did you learn? What was challenging?")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    // Tags
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Tags (optional)")
                            .font(.headline)

                        TextField("grammar, vocabulary, conversation", text: $tags)
                            .textFieldStyle(.roundedBorder)

                        Text("Separate tags with commas")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("Journal Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Skip") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveJournal()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private func saveJournal() {
        let tagArray = tags
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }

        let journal = JournalEntry(
            content: journalText,
            mood: selectedMood,
            tags: tagArray
        )

        journal.session = session
        modelContext.insert(journal)

        try? modelContext.save()
        dismiss()
    }
}
