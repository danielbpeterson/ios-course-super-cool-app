//
//  WorkoutTemplate+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for WorkoutTemplate entity
//

import Foundation
import CoreData

@objc(WorkoutTemplate)
public class WorkoutTemplate: NSManagedObject {

    /// Create a new workout template in the given context
    static func create(
        context: NSManagedObjectContext,
        name: String,
        category: String? = nil,
        description: String? = nil
    ) -> WorkoutTemplate {
        let template = WorkoutTemplate(context: context)
        template.id = UUID()
        template.name = name
        template.category = category
        template.templateDescription = description
        return template
    }

    /// Get exercises as an array sorted by order
    var exercisesArray: [TemplateExercise] {
        let set = exercises as? Set<TemplateExercise> ?? []
        return set.sorted { $0.order < $1.order }
    }
}
