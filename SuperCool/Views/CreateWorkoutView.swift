//
//  CreateWorkoutView.swift
//  SuperCool - Workout Tracker
//
//  View for creating a new workout
//

import SwiftUI

struct CreateWorkoutView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    @State private var workoutTitle = ""
    @State private var workoutDate = Date()
    @State private var notes = ""
    @State private var selectedExercises: [Exercise] = []
    @State private var showingExerciseSelector = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Workout Details")) {
                    TextField("Workout Title", text: $workoutTitle)
                    DatePicker("Date", selection: $workoutDate, displayedComponents: [.date, .hourAndMinute])
                }

                Section(header: Text("Notes")) {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }

                Section(header: Text("Exercises")) {
                    Button(action: { showingExerciseSelector = true }) {
                        Label("Add Exercises", systemImage: "plus.circle.fill")
                    }

                    ForEach(selectedExercises) { exercise in
                        Text(exercise.name)
                    }
                }
            }
            .navigationTitle("New Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveWorkout()
                    }
                    .disabled(workoutTitle.isEmpty)
                }
            }
            .sheet(isPresented: $showingExerciseSelector) {
                ExerciseSelectorView(selectedExercises: $selectedExercises)
            }
        }
    }

    private func saveWorkout() {
        let workout = Workout.create(
            context: viewContext,
            title: workoutTitle,
            date: workoutDate,
            notes: notes.isEmpty ? nil : notes
        )

        // Add selected exercises to workout
        for (index, exercise) in selectedExercises.enumerated() {
            _ = WorkoutExercise.create(
                context: viewContext,
                exercise: exercise,
                workout: workout,
                sets: 3,
                reps: 10,
                weight: 0,
                order: Int16(index)
            )
        }

        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Failed to save workout: \(error.localizedDescription)")
        }
    }
}

struct CreateWorkoutView_Previews: PreviewProvider {
    static var previews: some View {
        CreateWorkoutView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
