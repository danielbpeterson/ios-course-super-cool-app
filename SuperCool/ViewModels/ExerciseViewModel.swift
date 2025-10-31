//
//  ExerciseViewModel.swift
//  SuperCool - Workout Tracker
//
//  ViewModel for managing exercises
//

import Foundation
import CoreData
import SwiftUI

class ExerciseViewModel: ObservableObject {
    @Published var exercises: [Exercise] = []
    @Published var searchText = ""
    @Published var selectedMuscleGroup: String?

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchExercises()
    }

    /// Fetch all exercises from Core Data
    func fetchExercises() {
        let request: NSFetchRequest<Exercise> = Exercise.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Exercise.name, ascending: true)]

        do {
            exercises = try context.fetch(request)
        } catch {
            print("Failed to fetch exercises: \(error.localizedDescription)")
        }
    }

    /// Filtered exercises based on search and muscle group
    var filteredExercises: [Exercise] {
        var filtered = exercises

        // Filter by search text
        if !searchText.isEmpty {
            filtered = filtered.filter { exercise in
                exercise.name.localizedCaseInsensitiveContains(searchText) ||
                exercise.muscleGroup?.localizedCaseInsensitiveContains(searchText) ?? false
            }
        }

        // Filter by muscle group
        if let muscleGroup = selectedMuscleGroup {
            filtered = filtered.filter { $0.muscleGroup == muscleGroup }
        }

        return filtered
    }

    /// Get all unique muscle groups
    var muscleGroups: [String] {
        let groups = Set(exercises.compactMap { $0.muscleGroup })
        return Array(groups).sorted()
    }

    /// Create a new custom exercise
    func createExercise(
        name: String,
        muscleGroup: String?,
        category: String?,
        description: String?,
        instructions: String?
    ) -> Exercise {
        let exercise = Exercise.create(
            context: context,
            name: name,
            muscleGroup: muscleGroup,
            category: category,
            description: description,
            instructions: instructions,
            isCustom: true
        )
        saveContext()
        fetchExercises()
        return exercise
    }

    /// Delete an exercise
    func deleteExercise(_ exercise: Exercise) {
        context.delete(exercise)
        saveContext()
        fetchExercises()
    }

    /// Save context
    private func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Failed to save context: \(error.localizedDescription)")
            }
        }
    }

    /// Get exercise history for progress tracking
    func getExerciseHistory(for exercise: Exercise) -> [(date: Date, volume: Double)] {
        guard let workoutExercises = exercise.workoutExercises as? Set<WorkoutExercise> else {
            return []
        }

        let history = workoutExercises.compactMap { workoutExercise -> (Date, Double)? in
            guard let workout = workoutExercise.workout else { return nil }
            return (workout.date, workoutExercise.volume)
        }

        return history.sorted { $0.date < $1.date }
    }
}
