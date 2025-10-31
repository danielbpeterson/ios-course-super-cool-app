//
//  TemplateExercise+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for TemplateExercise entity
//

import Foundation
import CoreData

@objc(TemplateExercise)
public class TemplateExercise: NSManagedObject {

    /// Create a new template exercise in the given context
    static func create(
        context: NSManagedObjectContext,
        exercise: Exercise,
        template: WorkoutTemplate,
        sets: Int16,
        reps: Int16,
        weight: Double,
        order: Int16,
        restTime: Int32 = 60
    ) -> TemplateExercise {
        let templateExercise = TemplateExercise(context: context)
        templateExercise.id = UUID()
        templateExercise.exercise = exercise
        templateExercise.template = template
        templateExercise.sets = sets
        templateExercise.reps = reps
        templateExercise.weight = weight
        templateExercise.order = order
        templateExercise.restTime = restTime
        return templateExercise
    }
}
