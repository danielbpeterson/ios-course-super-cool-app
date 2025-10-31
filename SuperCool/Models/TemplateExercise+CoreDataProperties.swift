//
//  TemplateExercise+CoreDataProperties.swift
//  SuperCool - Workout Tracker
//
//  Core Data properties for TemplateExercise entity
//

import Foundation
import CoreData

extension TemplateExercise {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TemplateExercise> {
        return NSFetchRequest<TemplateExercise>(entityName: "TemplateExercise")
    }

    @NSManaged public var id: UUID
    @NSManaged public var sets: Int16
    @NSManaged public var reps: Int16
    @NSManaged public var weight: Double
    @NSManaged public var order: Int16
    @NSManaged public var restTime: Int32
    @NSManaged public var exercise: Exercise?
    @NSManaged public var template: WorkoutTemplate?
}

extension TemplateExercise: Identifiable {}
