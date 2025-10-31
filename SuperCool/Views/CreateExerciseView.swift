//
//  CreateExerciseView.swift
//  SuperCool - Workout Tracker
//
//  View for creating a custom exercise
//

import SwiftUI

struct CreateExerciseView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var muscleGroup = ""
    @State private var category = ""
    @State private var exerciseDescription = ""
    @State private var instructions = ""

    let muscleGroups = ["Chest", "Back", "Legs", "Shoulders", "Arms", "Core"]
    let categories = ["Compound", "Isolation", "Bodyweight", "Cardio", "Isometric"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Basic Info")) {
                    TextField("Exercise Name", text: $name)

                    Picker("Muscle Group", selection: $muscleGroup) {
                        Text("Select...").tag("")
                        ForEach(muscleGroups, id: \.self) { group in
                            Text(group).tag(group)
                        }
                    }

                    Picker("Category", selection: $category) {
                        Text("Select...").tag("")
                        ForEach(categories, id: \.self) { cat in
                            Text(cat).tag(cat)
                        }
                    }
                }

                Section(header: Text("Description (Optional)")) {
                    TextEditor(text: $exerciseDescription)
                        .frame(height: 80)
                }

                Section(header: Text("Instructions (Optional)")) {
                    TextEditor(text: $instructions)
                        .frame(height: 120)
                }
            }
            .navigationTitle("New Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveExercise()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
    }

    private func saveExercise() {
        _ = Exercise.create(
            context: viewContext,
            name: name,
            muscleGroup: muscleGroup.isEmpty ? nil : muscleGroup,
            category: category.isEmpty ? nil : category,
            description: exerciseDescription.isEmpty ? nil : exerciseDescription,
            instructions: instructions.isEmpty ? nil : instructions,
            isCustom: true
        )

        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Failed to save exercise: \(error.localizedDescription)")
        }
    }
}

struct CreateExerciseView_Previews: PreviewProvider {
    static var previews: some View {
        CreateExerciseView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
