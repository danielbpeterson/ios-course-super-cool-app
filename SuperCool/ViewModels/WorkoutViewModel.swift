//
//  WorkoutViewModel.swift
//  SuperCool - Workout Tracker
//
//  ViewModel for managing workouts
//

import Foundation
import CoreData
import SwiftUI

class WorkoutViewModel: ObservableObject {
    @Published var workouts: [Workout] = []
    @Published var searchText = ""

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        fetchWorkouts()
    }

    /// Fetch all workouts from Core Data
    func fetchWorkouts() {
        let request: NSFetchRequest<Workout> = Workout.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Workout.date, ascending: false)]

        do {
            workouts = try context.fetch(request)
        } catch {
            print("Failed to fetch workouts: \(error.localizedDescription)")
        }
    }

    /// Filtered workouts based on search text
    var filteredWorkouts: [Workout] {
        if searchText.isEmpty {
            return workouts
        }
        return workouts.filter { workout in
            workout.title.localizedCaseInsensitiveContains(searchText)
        }
    }

    /// Create a new workout
    func createWorkout(title: String, date: Date = Date(), notes: String? = nil) -> Workout {
        let workout = Workout.create(
            context: context,
            title: title,
            date: date,
            notes: notes
        )
        saveContext()
        fetchWorkouts()
        return workout
    }

    /// Delete a workout
    func deleteWorkout(_ workout: Workout) {
        context.delete(workout)
        saveContext()
        fetchWorkouts()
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

    /// Get workouts for a specific date range
    func workoutsInRange(from startDate: Date, to endDate: Date) -> [Workout] {
        workouts.filter { $0.date >= startDate && $0.date <= endDate }
    }

    /// Get total workout count for a date range
    func workoutCountInRange(from startDate: Date, to endDate: Date) -> Int {
        workoutsInRange(from: startDate, to: endDate).count
    }

    /// Get total volume for a date range
    func totalVolumeInRange(from startDate: Date, to endDate: Date) -> Double {
        workoutsInRange(from: startDate, to: endDate).reduce(0) { $0 + $1.totalVolume }
    }
}
