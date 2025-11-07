//
//  AddLanguageView.swift
//  LanguageTracker
//
//  View for adding a new language
//

import SwiftUI
import SwiftData

struct AddLanguageView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var languageName: String = ""
    @State private var nativeName: String = ""
    @State private var selectedColor: String = "#FF6B6B"
    @State private var selectedMascot: String = "han"

    let colorOptions = [
        ("Red", "#FF6B6B"),
        ("Orange", "#FF9F43"),
        ("Yellow", "#FFC048"),
        ("Green", "#54A259"),
        ("Blue", "#5C7CFA"),
        ("Purple", "#9775FA"),
        ("Pink", "#E91E63")
    ]

    let mascotOptions = [
        ("한 (Han)", "han"),
        ("글 (Geul)", "geul"),
        ("말 (Mal)", "mal")
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Language Details") {
                    TextField("Language Name", text: $languageName)
                        .autocorrectionDisabled()

                    TextField("Native Name (Optional)", text: $nativeName)
                        .autocorrectionDisabled()
                }

                Section("Accent Color") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 60))], spacing: 12) {
                        ForEach(colorOptions, id: \.1) { option in
                            Button {
                                selectedColor = option.1
                            } label: {
                                Circle()
                                    .fill(Color(hex: option.1) ?? .blue)
                                    .frame(width: 50, height: 50)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.primary, lineWidth: selectedColor == option.1 ? 3 : 0)
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 8)
                }

                Section("Character Mascot") {
                    Picker("Mascot", selection: $selectedMascot) {
                        ForEach(mascotOptions, id: \.1) { option in
                            Text(option.0).tag(option.1)
                        }
                    }
                    .pickerStyle(.segmented)

                    Text("Your learning companion that celebrates your progress!")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Section("Quick Tips") {
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Track all four skills: listening, speaking, reading, writing", systemImage: "lightbulb.fill")
                        Label("Use Focus Timer for distraction-free study", systemImage: "timer")
                        Label("Set goals to stay motivated", systemImage: "target")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Add Language")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addLanguage()
                    }
                    .fontWeight(.semibold)
                    .disabled(languageName.isEmpty)
                }
            }
        }
    }

    private func addLanguage() {
        let language = Language(
            name: languageName,
            nativeName: nativeName,
            colorHex: selectedColor,
            mascotStyle: selectedMascot
        )

        modelContext.insert(language)
        try? modelContext.save()

        dismiss()
    }
}
