//
//  WorkoutExercise+CoreDataProperties.swift
//  SuperCool - Workout Tracker
//
//  Core Data properties for WorkoutExercise entity
//

import Foundation
import CoreData

extension WorkoutExercise {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WorkoutExercise> {
        return NSFetchRequest<WorkoutExercise>(entityName: "WorkoutExercise")
    }

    @NSManaged public var id: UUID
    @NSManaged public var sets: Int16
    @NSManaged public var reps: Int16
    @NSManaged public var weight: Double
    @NSManaged public var order: Int16
    @NSManaged public var restTime: Int32
    @NSManaged public var notes: String?
    @NSManaged public var exercise: Exercise
    @NSManaged public var workout: Workout
}

extension WorkoutExercise: Identifiable {}
