//
//  Workout+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for Workout entity
//

import Foundation
import CoreData

@objc(Workout)
public class Workout: NSManagedObject {

    /// Create a new workout in the given context
    static func create(
        context: NSManagedObjectContext,
        title: String,
        date: Date = Date(),
        duration: Int32 = 0,
        notes: String? = nil
    ) -> Workout {
        let workout = Workout(context: context)
        workout.id = UUID()
        workout.title = title
        workout.date = date
        workout.duration = duration
        workout.notes = notes
        return workout
    }

    /// Get exercises as an array sorted by order
    var exercisesArray: [WorkoutExercise] {
        let set = exercises as? Set<WorkoutExercise> ?? []
        return set.sorted { $0.order < $1.order }
    }

    /// Calculate total volume (sets × reps × weight) for the workout
    var totalVolume: Double {
        exercisesArray.reduce(0) { total, exercise in
            total + (Double(exercise.sets) * Double(exercise.reps) * exercise.weight)
        }
    }

    /// Format duration as string (e.g., "1h 30m")
    var durationFormatted: String {
        let hours = duration / 3600
        let minutes = (duration % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}
