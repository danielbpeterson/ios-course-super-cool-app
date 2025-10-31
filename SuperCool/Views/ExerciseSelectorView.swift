//
//  ExerciseSelectorView.swift
//  SuperCool - Workout Tracker
//
//  View for selecting exercises from the library
//

import SwiftUI
import CoreData

struct ExerciseSelectorView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Exercise.name, ascending: true)],
        animation: .default)
    private var exercises: FetchedResults<Exercise>

    @Binding var selectedExercise: Exercise?
    var selectedExercises: Binding<[Exercise]>?
    var multiSelect: Bool = true

    @State private var searchText = ""
    @State private var localSelectedExercises: Set<Exercise> = []

    init(selectedExercise: Binding<Exercise?>? = nil, selectedExercises: Binding<[Exercise]>? = nil, multiSelect: Bool = true) {
        if let selectedExercise = selectedExercise {
            self._selectedExercise = selectedExercise
            self.selectedExercises = nil
            self.multiSelect = false
        } else {
            self._selectedExercise = .constant(nil)
            self.selectedExercises = selectedExercises
            self.multiSelect = multiSelect
        }
    }

    var filteredExercises: [Exercise] {
        if searchText.isEmpty {
            return Array(exercises)
        }
        return exercises.filter { exercise in
            exercise.name.localizedCaseInsensitiveContains(searchText) ||
            exercise.muscleGroup?.localizedCaseInsensitiveContains(searchText) ?? false
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                SearchBar(text: $searchText, placeholder: "Search exercises...")

                List {
                    ForEach(filteredExercises, id: \.id) { exercise in
                        Button(action: {
                            if multiSelect {
                                toggleSelection(exercise)
                            } else {
                                selectedExercise = exercise
                                dismiss()
                            }
                        }) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(exercise.name)
                                        .font(.headline)
                                        .foregroundColor(.primary)

                                    if let muscleGroup = exercise.muscleGroup {
                                        Text(muscleGroup)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }

                                Spacer()

                                if multiSelect && localSelectedExercises.contains(exercise) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Select Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                if multiSelect {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            selectedExercises?.wrappedValue = Array(localSelectedExercises)
                            dismiss()
                        }
                    }
                }
            }
            .onAppear {
                if let exercises = selectedExercises?.wrappedValue {
                    localSelectedExercises = Set(exercises)
                }
            }
        }
    }

    private func toggleSelection(_ exercise: Exercise) {
        if localSelectedExercises.contains(exercise) {
            localSelectedExercises.remove(exercise)
        } else {
            localSelectedExercises.insert(exercise)
        }
    }
}
