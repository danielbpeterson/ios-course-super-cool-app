//
//  PersistenceController.swift
//  SuperCool - Workout Tracker
//
//  Core Data stack and persistence management
//

import CoreData

/// Manages the Core Data stack for the workout tracking application
class PersistenceController {
    // Singleton instance for app-wide access
    static let shared = PersistenceController()

    // Preview instance with sample data for SwiftUI previews
    static var preview: PersistenceController = {
        let controller = PersistenceController(inMemory: true)
        let context = controller.container.viewContext

        // Create sample exercises
        let exercises = [
            ("Bench Press", "Chest", "Compound upper body exercise"),
            ("Squats", "Legs", "Compound lower body exercise"),
            ("Deadlift", "Back", "Full body compound exercise"),
            ("Pull-ups", "Back", "Upper body pulling exercise"),
            ("Overhead Press", "Shoulders", "Shoulder pressing exercise")
        ]

        for (name, muscle, description) in exercises {
            let exercise = Exercise(context: context)
            exercise.id = UUID()
            exercise.name = name
            exercise.muscleGroup = muscle
            exercise.exerciseDescription = description
            exercise.isCustom = false
        }

        // Create sample workout
        let workout = Workout(context: context)
        workout.id = UUID()
        workout.title = "Sample Workout"
        workout.date = Date()
        workout.duration = 3600

        do {
            try context.save()
        } catch {
            print("Preview data error: \(error.localizedDescription)")
        }

        return controller
    }()

    // Core Data persistent container
    let container: NSPersistentContainer

    /// Initialize the persistence controller
    /// - Parameter inMemory: If true, stores data in memory only (for testing/previews)
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "WorkoutTracker")

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Core Data store failed to load: \(error.localizedDescription)")
            }
        }

        // Enable automatic merging of changes
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }

    /// Save changes in the context
    func save() {
        let context = container.viewContext

        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Failed to save context: \(error.localizedDescription)")
            }
        }
    }

    /// Delete an object from the context
    func delete(_ object: NSManagedObject) {
        container.viewContext.delete(object)
        save()
    }

    /// Fetch all workouts sorted by date (newest first)
    func fetchWorkouts() -> [Workout] {
        let request: NSFetchRequest<Workout> = Workout.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Workout.date, ascending: false)]

        do {
            return try container.viewContext.fetch(request)
        } catch {
            print("Failed to fetch workouts: \(error.localizedDescription)")
            return []
        }
    }

    /// Fetch all exercises
    func fetchExercises() -> [Exercise] {
        let request: NSFetchRequest<Exercise> = Exercise.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Exercise.name, ascending: true)]

        do {
            return try container.viewContext.fetch(request)
        } catch {
            print("Failed to fetch exercises: \(error.localizedDescription)")
            return []
        }
    }
}
