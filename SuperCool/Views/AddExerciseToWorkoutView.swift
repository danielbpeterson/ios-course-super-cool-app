//
//  AddExerciseToWorkoutView.swift
//  SuperCool - Workout Tracker
//
//  View for adding exercises to an existing workout
//

import SwiftUI

struct AddExerciseToWorkoutView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    let workout: Workout

    @State private var selectedExercise: Exercise?
    @State private var sets: Int = 3
    @State private var reps: Int = 10
    @State private var weight: Double = 0
    @State private var restTime: Int = 60
    @State private var notes = ""
    @State private var showingExerciseSelector = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Exercise")) {
                    Button(action: { showingExerciseSelector = true }) {
                        if let exercise = selectedExercise {
                            HStack {
                                Text(exercise.name)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.secondary)
                            }
                        } else {
                            HStack {
                                Text("Select Exercise")
                                    .foregroundColor(.secondary)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .foregroundColor(.primary)
                }

                Section(header: Text("Details")) {
                    Stepper("Sets: \(sets)", value: $sets, in: 1...20)
                    Stepper("Reps: \(reps)", value: $reps, in: 1...100)

                    HStack {
                        Text("Weight")
                        Spacer()
                        TextField("0", value: $weight, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                        Text("lbs")
                            .foregroundColor(.secondary)
                    }

                    Stepper("Rest: \(restTime)s", value: $restTime, in: 0...600, step: 15)
                }

                Section(header: Text("Notes (Optional)")) {
                    TextEditor(text: $notes)
                        .frame(height: 80)
                }
            }
            .navigationTitle("Add Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        addExercise()
                    }
                    .disabled(selectedExercise == nil)
                }
            }
            .sheet(isPresented: $showingExerciseSelector) {
                ExerciseSelectorView(selectedExercise: $selectedExercise, multiSelect: false)
            }
        }
    }

    private func addExercise() {
        guard let exercise = selectedExercise else { return }

        let order = Int16(workout.exercisesArray.count)
        _ = WorkoutExercise.create(
            context: viewContext,
            exercise: exercise,
            workout: workout,
            sets: Int16(sets),
            reps: Int16(reps),
            weight: weight,
            order: order,
            restTime: Int32(restTime),
            notes: notes.isEmpty ? nil : notes
        )

        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Failed to add exercise: \(error.localizedDescription)")
        }
    }
}
