//
//  WorkoutTemplate+CoreDataProperties.swift
//  SuperCool - Workout Tracker
//
//  Core Data properties for WorkoutTemplate entity
//

import Foundation
import CoreData

extension WorkoutTemplate {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WorkoutTemplate> {
        return NSFetchRequest<WorkoutTemplate>(entityName: "WorkoutTemplate")
    }

    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var category: String?
    @NSManaged public var templateDescription: String?
    @NSManaged public var exercises: NSSet?
}

// MARK: Generated accessors for exercises
extension WorkoutTemplate {

    @objc(addExercisesObject:)
    @NSManaged public func addToExercises(_ value: TemplateExercise)

    @objc(removeExercisesObject:)
    @NSManaged public func removeFromExercises(_ value: TemplateExercise)

    @objc(addExercises:)
    @NSManaged public func addToExercises(_ values: NSSet)

    @objc(removeExercises:)
    @NSManaged public func removeFromExercises(_ values: NSSet)
}

extension WorkoutTemplate: Identifiable {}
