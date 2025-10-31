//
//  WorkoutTrackerApp.swift
//  SuperCool - Workout Tracker
//
//  Main app entry point using SwiftUI App lifecycle
//

import SwiftUI

@main
struct WorkoutTrackerApp: App {
    let persistenceController = PersistenceController.shared

    init() {
        // Populate default exercises on first launch
        let context = persistenceController.container.viewContext
        ExerciseLibrary.populateDefaultExercises(context: context)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
