//
//  AddGoalView.swift
//  LanguageTracker
//
//  View for creating a new goal
//

import SwiftUI
import SwiftData

struct AddGoalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let language: Language

    @State private var title: String = ""
    @State private var description: String = ""
    @State private var targetHours: Double = 50
    @State private var hasDeadline: Bool = false
    @State private var deadline: Date = Calendar.current.date(byAdding: .month, value: 1, to: Date()) ?? Date()
    @State private var hasSkillFocus: Bool = false
    @State private var selectedSkill: SkillType = .reading

    var body: some View {
        NavigationStack {
            Form {
                Section("Goal Details") {
                    TextField("Goal Title", text: $title)
                        .autocorrectionDisabled()

                    TextField("Description (Optional)", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Target") {
                    HStack {
                        Text("Target Hours")
                        Spacer()
                        TextField("Hours", value: $targetHours, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                    }

                    Stepper(value: $targetHours, in: 1...1000, step: 5) {
                        Text("\(Int(targetHours)) hours")
                            .foregroundColor(.secondary)
                    }
                }

                Section {
                    Toggle("Set Deadline", isOn: $hasDeadline)

                    if hasDeadline {
                        DatePicker("Deadline", selection: $deadline, in: Date()..., displayedComponents: .date)
                    }
                }

                Section {
                    Toggle("Focus on Specific Skill", isOn: $hasSkillFocus)

                    if hasSkillFocus {
                        Picker("Skill", selection: $selectedSkill) {
                            ForEach(SkillType.allCases, id: \.self) { skill in
                                Label(skill.rawValue, systemImage: skill.icon)
                                    .tag(skill)
                            }
                        }
                    }
                }

                Section("Examples") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("• Complete 100 hours of listening practice")
                        Text("• Finish reading 5 books (50 hours)")
                        Text("• Practice speaking 2 hours per week for 3 months")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
            }
            .navigationTitle("New Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Create") {
                        createGoal()
                    }
                    .fontWeight(.semibold)
                    .disabled(title.isEmpty)
                }
            }
        }
    }

    private func createGoal() {
        let goal = Goal(
            title: title,
            description: description,
            targetHours: targetHours,
            deadline: hasDeadline ? deadline : nil,
            skillType: hasSkillFocus ? selectedSkill : nil,
            language: language
        )

        modelContext.insert(goal)
        try? modelContext.save()

        dismiss()
    }
}
