//
//  ExerciseDetailView.swift
//  SuperCool - Workout Tracker
//
//  Detailed view of an exercise with instructions and history
//

import SwiftUI

struct ExerciseDetailView: View {
    @ObservedObject var exercise: Exercise
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(exercise.name)
                            .font(.title)
                            .fontWeight(.bold)

                        if exercise.isCustom {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                        }
                    }

                    HStack {
                        if let muscleGroup = exercise.muscleGroup {
                            Label(muscleGroup, systemImage: "figure.strengthtraining.traditional")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }

                        if let category = exercise.category {
                            Label(category, systemImage: "tag")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(10)

                // Description
                if let description = exercise.exerciseDescription, !description.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.headline)
                        Text(description)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                }

                // Instructions
                if let instructions = exercise.instructions, !instructions.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Instructions")
                            .font(.headline)
                        Text(instructions)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                }

                // Exercise History (if used in workouts)
                if let workoutExercises = exercise.workoutExercises as? Set<WorkoutExercise>,
                   !workoutExercises.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent History")
                            .font(.headline)

                        ForEach(Array(workoutExercises.prefix(5)), id: \.id) { workoutExercise in
                            if let workout = workoutExercise.workout {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(workout.title)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text(workout.date, style: .date)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text("\(workoutExercise.sets) × \(workoutExercise.reps) @ \(String(format: "%.1f", workoutExercise.weight)) lbs")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ExerciseDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.preview.container.viewContext
        let exercise = Exercise.create(
            context: context,
            name: "Bench Press",
            muscleGroup: "Chest",
            category: "Compound",
            description: "Classic chest exercise",
            instructions: "Lower bar to chest, press up",
            isCustom: false
        )

        return NavigationView {
            ExerciseDetailView(exercise: exercise)
        }
    }
}
