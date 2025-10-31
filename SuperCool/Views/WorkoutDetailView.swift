//
//  WorkoutDetailView.swift
//  SuperCool - Workout Tracker
//
//  Detailed view of a single workout with exercises
//

import SwiftUI

struct WorkoutDetailView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @ObservedObject var workout: Workout
    @State private var showingAddExercise = false
    @State private var showingTimer = false
    @State private var editMode = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Workout Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(workout.title)
                        .font(.title)
                        .fontWeight(.bold)

                    HStack {
                        Label(workout.date.formatted(date: .long, time: .shortened), systemImage: "calendar")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        if workout.duration > 0 {
                            Label(workout.durationFormatted, systemImage: "clock")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }

                    if let notes = workout.notes, !notes.isEmpty {
                        Text(notes)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .padding(.top, 4)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(10)

                // Exercises Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Exercises")
                            .font(.headline)
                        Spacer()
                        Button(action: { showingAddExercise = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title3)
                        }
                    }

                    if workout.exercisesArray.isEmpty {
                        Text("No exercises added yet")
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                            .padding()
                    } else {
                        ForEach(workout.exercisesArray) { exercise in
                            WorkoutExerciseCardView(workoutExercise: exercise, showTimer: $showingTimer)
                        }
                    }
                }

                // Summary Section
                if !workout.exercisesArray.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Summary")
                            .font(.headline)

                        HStack {
                            VStack(alignment: .leading) {
                                Text("Total Exercises")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text("\(workout.exercisesArray.count)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                            VStack(alignment: .leading) {
                                Text("Total Volume")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text(String(format: "%.0f lbs", workout.totalVolume))
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingAddExercise) {
            AddExerciseToWorkoutView(workout: workout)
        }
        .sheet(isPresented: $showingTimer) {
            RestTimerView()
        }
    }
}

struct WorkoutExerciseCardView: View {
    @ObservedObject var workoutExercise: WorkoutExercise
    @Binding var showTimer: Bool
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(workoutExercise.exercise?.name ?? "Unknown Exercise")
                        .font(.headline)

                    Text("\(workoutExercise.sets) sets × \(workoutExercise.reps) reps @ \(String(format: "%.1f", workoutExercise.weight)) lbs")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: { showTimer = true }) {
                    Image(systemName: "timer")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
            }

            if isExpanded {
                Divider()

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("Volume:")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(String(format: "%.0f lbs", workoutExercise.volume))
                            .font(.caption)
                            .fontWeight(.semibold)
                    }

                    if let notes = workoutExercise.notes, !notes.isEmpty {
                        Text("Notes: \(notes)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
        .onTapGesture {
            withAnimation {
                isExpanded.toggle()
            }
        }
    }
}

struct WorkoutDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.preview.container.viewContext
        let workout = Workout.create(context: context, title: "Test Workout")

        return NavigationView {
            WorkoutDetailView(workout: workout)
        }
        .environment(\.managedObjectContext, context)
    }
}
