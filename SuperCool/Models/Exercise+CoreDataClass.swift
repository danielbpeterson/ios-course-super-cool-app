//
//  Exercise+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for Exercise entity
//

import Foundation
import CoreData

@objc(Exercise)
public class Exercise: NSManagedObject {

    /// Create a new exercise in the given context
    static func create(
        context: NSManagedObjectContext,
        name: String,
        muscleGroup: String? = nil,
        category: String? = nil,
        description: String? = nil,
        instructions: String? = nil,
        isCustom: Bool = true
    ) -> Exercise {
        let exercise = Exercise(context: context)
        exercise.id = UUID()
        exercise.name = name
        exercise.muscleGroup = muscleGroup
        exercise.category = category
        exercise.exerciseDescription = description
        exercise.instructions = instructions
        exercise.isCustom = isCustom
        return exercise
    }
}
