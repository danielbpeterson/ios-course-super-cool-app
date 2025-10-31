//
//  WorkoutExercise+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for WorkoutExercise entity
//  Represents an exercise performed in a specific workout
//

import Foundation
import CoreData

@objc(WorkoutExercise)
public class WorkoutExercise: NSManagedObject {

    /// Create a new workout exercise in the given context
    static func create(
        context: NSManagedObjectContext,
        exercise: Exercise,
        workout: Workout,
        sets: Int16,
        reps: Int16,
        weight: Double,
        order: Int16,
        restTime: Int32 = 60,
        notes: String? = nil
    ) -> WorkoutExercise {
        let workoutExercise = WorkoutExercise(context: context)
        workoutExercise.id = UUID()
        workoutExercise.exercise = exercise
        workoutExercise.workout = workout
        workoutExercise.sets = sets
        workoutExercise.reps = reps
        workoutExercise.weight = weight
        workoutExercise.order = order
        workoutExercise.restTime = restTime
        workoutExercise.notes = notes
        return workoutExercise
    }

    /// Calculate total volume for this exercise (sets × reps × weight)
    var volume: Double {
        Double(sets) * Double(reps) * weight
    }

    /// Format rest time as string (e.g., "1:30" for 90 seconds)
    var restTimeFormatted: String {
        let minutes = restTime / 60
        let seconds = restTime % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}
