//
//  Exercise+CoreDataProperties.swift
//  SuperCool - Workout Tracker
//
//  Core Data properties for Exercise entity
//

import Foundation
import CoreData

extension Exercise {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Exercise> {
        return NSFetchRequest<Exercise>(entityName: "Exercise")
    }

    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var muscleGroup: String?
    @NSManaged public var category: String?
    @NSManaged public var exerciseDescription: String?
    @NSManaged public var instructions: String?
    @NSManaged public var isCustom: Bool
    @NSManaged public var workoutExercises: NSSet?
}

// MARK: Generated accessors for workoutExercises
extension Exercise {

    @objc(addWorkoutExercisesObject:)
    @NSManaged public func addToWorkoutExercises(_ value: WorkoutExercise)

    @objc(removeWorkoutExercisesObject:)
    @NSManaged public func removeFromWorkoutExercises(_ value: WorkoutExercise)

    @objc(addWorkoutExercises:)
    @NSManaged public func addToWorkoutExercises(_ values: NSSet)

    @objc(removeWorkoutExercises:)
    @NSManaged public func removeFromWorkoutExercises(_ values: NSSet)
}

extension Exercise: Identifiable {}
