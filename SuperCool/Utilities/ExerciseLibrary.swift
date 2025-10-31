//
//  ExerciseLibrary.swift
//  SuperCool - Workout Tracker
//
//  Pre-defined library of common exercises with instructions
//

import Foundation
import CoreData

struct ExerciseData {
    let name: String
    let muscleGroup: String
    let category: String
    let description: String
    let instructions: String
}

/// Manages the built-in exercise library
class ExerciseLibrary {

    /// Default exercise library with common exercises
    static let defaultExercises: [ExerciseData] = [
        // Chest Exercises
        ExerciseData(
            name: "Bench Press",
            muscleGroup: "Chest",
            category: "Compound",
            description: "Classic chest exercise using a barbell",
            instructions: "1. Lie on bench with feet flat on floor\n2. Grip barbell slightly wider than shoulder width\n3. Lower bar to chest with control\n4. Press bar back up to starting position\n5. Keep shoulder blades retracted throughout"
        ),
        ExerciseData(
            name: "Incline Dumbbell Press",
            muscleGroup: "Chest",
            category: "Compound",
            description: "Upper chest focused pressing movement",
            instructions: "1. Set bench to 30-45 degree incline\n2. Hold dumbbells at shoulder level\n3. Press dumbbells up and together\n4. Lower with control to starting position\n5. Keep core engaged throughout"
        ),
        ExerciseData(
            name: "Push-ups",
            muscleGroup: "Chest",
            category: "Bodyweight",
            description: "Bodyweight chest, shoulder, and tricep exercise",
            instructions: "1. Start in plank position\n2. Lower body until chest nearly touches floor\n3. Keep elbows at 45-degree angle\n4. Push back up to starting position\n5. Maintain straight line from head to heels"
        ),
        ExerciseData(
            name: "Cable Flyes",
            muscleGroup: "Chest",
            category: "Isolation",
            description: "Isolation exercise for chest using cables",
            instructions: "1. Set cables to chest height\n2. Step forward with one foot\n3. Bring handles together in front of chest\n4. Return to starting position with control\n5. Keep slight bend in elbows throughout"
        ),

        // Back Exercises
        ExerciseData(
            name: "Deadlift",
            muscleGroup: "Back",
            category: "Compound",
            description: "Full body compound exercise focusing on posterior chain",
            instructions: "1. Stand with feet hip-width apart\n2. Grip bar just outside legs\n3. Keep back straight, chest up\n4. Drive through heels to stand\n5. Lower bar with control to starting position"
        ),
        ExerciseData(
            name: "Pull-ups",
            muscleGroup: "Back",
            category: "Compound",
            description: "Upper body pulling exercise using bodyweight",
            instructions: "1. Hang from bar with palms facing away\n2. Pull body up until chin over bar\n3. Keep core engaged\n4. Lower with control to full hang\n5. Avoid swinging or using momentum"
        ),
        ExerciseData(
            name: "Barbell Row",
            muscleGroup: "Back",
            category: "Compound",
            description: "Compound rowing movement for back thickness",
            instructions: "1. Hinge at hips with slight knee bend\n2. Grip bar slightly wider than shoulders\n3. Pull bar to lower chest/upper abdomen\n4. Squeeze shoulder blades together\n5. Lower with control"
        ),
        ExerciseData(
            name: "Lat Pulldown",
            muscleGroup: "Back",
            category: "Compound",
            description: "Machine-based vertical pulling exercise",
            instructions: "1. Sit at lat pulldown machine\n2. Grip bar wider than shoulder width\n3. Pull bar down to upper chest\n4. Squeeze shoulder blades together\n5. Return to starting position with control"
        ),

        // Leg Exercises
        ExerciseData(
            name: "Squats",
            muscleGroup: "Legs",
            category: "Compound",
            description: "Fundamental lower body compound exercise",
            instructions: "1. Place bar across upper back\n2. Feet shoulder-width apart\n3. Lower hips back and down\n4. Keep chest up and knees tracking over toes\n5. Drive through heels to stand"
        ),
        ExerciseData(
            name: "Romanian Deadlift",
            muscleGroup: "Legs",
            category: "Compound",
            description: "Hamstring-focused hip hinge movement",
            instructions: "1. Hold bar at hip level\n2. Hinge at hips, lowering bar down legs\n3. Keep slight bend in knees\n4. Feel stretch in hamstrings\n5. Drive hips forward to return to start"
        ),
        ExerciseData(
            name: "Leg Press",
            muscleGroup: "Legs",
            category: "Compound",
            description: "Machine-based lower body pressing exercise",
            instructions: "1. Sit in leg press machine\n2. Place feet shoulder-width on platform\n3. Lower platform until knees at 90 degrees\n4. Press through heels to extend legs\n5. Don't lock out knees at top"
        ),
        ExerciseData(
            name: "Lunges",
            muscleGroup: "Legs",
            category: "Compound",
            description: "Single-leg exercise for balance and strength",
            instructions: "1. Step forward with one leg\n2. Lower back knee toward ground\n3. Keep front knee over ankle\n4. Push through front heel to return\n5. Alternate legs"
        ),

        // Shoulder Exercises
        ExerciseData(
            name: "Overhead Press",
            muscleGroup: "Shoulders",
            category: "Compound",
            description: "Primary shoulder pressing movement",
            instructions: "1. Hold bar at shoulder height\n2. Press bar straight overhead\n3. Keep core tight\n4. Lock out arms at top\n5. Lower with control to shoulders"
        ),
        ExerciseData(
            name: "Lateral Raises",
            muscleGroup: "Shoulders",
            category: "Isolation",
            description: "Isolation exercise for side delts",
            instructions: "1. Hold dumbbells at sides\n2. Raise arms out to sides\n3. Stop when parallel to floor\n4. Keep slight bend in elbows\n5. Lower with control"
        ),
        ExerciseData(
            name: "Face Pulls",
            muscleGroup: "Shoulders",
            category: "Isolation",
            description: "Rear delt and upper back exercise",
            instructions: "1. Set rope attachment at face height\n2. Pull rope toward face\n3. Separate hands as you pull\n4. Squeeze shoulder blades together\n5. Return with control"
        ),

        // Arm Exercises
        ExerciseData(
            name: "Barbell Curl",
            muscleGroup: "Arms",
            category: "Isolation",
            description: "Classic bicep builder",
            instructions: "1. Hold bar with underhand grip\n2. Curl bar up to shoulders\n3. Keep elbows stationary\n4. Squeeze biceps at top\n5. Lower with control"
        ),
        ExerciseData(
            name: "Tricep Dips",
            muscleGroup: "Arms",
            category: "Compound",
            description: "Bodyweight tricep exercise",
            instructions: "1. Support body on parallel bars\n2. Lower body by bending elbows\n3. Keep elbows close to body\n4. Lower until upper arms parallel to floor\n5. Press back up to starting position"
        ),
        ExerciseData(
            name: "Hammer Curls",
            muscleGroup: "Arms",
            category: "Isolation",
            description: "Bicep and forearm exercise with neutral grip",
            instructions: "1. Hold dumbbells with neutral grip\n2. Curl dumbbells up to shoulders\n3. Keep elbows stationary\n4. Thumbs stay pointing up throughout\n5. Lower with control"
        ),

        // Core Exercises
        ExerciseData(
            name: "Plank",
            muscleGroup: "Core",
            category: "Isometric",
            description: "Isometric core stability exercise",
            instructions: "1. Support body on forearms and toes\n2. Keep body in straight line\n3. Engage core and glutes\n4. Don't let hips sag\n5. Breathe steadily throughout"
        ),
        ExerciseData(
            name: "Russian Twists",
            muscleGroup: "Core",
            category: "Isolation",
            description: "Rotational core exercise",
            instructions: "1. Sit with knees bent, feet elevated\n2. Lean back slightly\n3. Rotate torso side to side\n4. Touch weight to floor each side\n5. Keep core engaged throughout"
        )
    ]

    /// Populate database with default exercises
    static func populateDefaultExercises(context: NSManagedObjectContext) {
        // Check if exercises already exist
        let fetchRequest: NSFetchRequest<Exercise> = Exercise.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "isCustom == NO")

        do {
            let existingExercises = try context.fetch(fetchRequest)
            if !existingExercises.isEmpty {
                print("Default exercises already populated")
                return
            }

            // Add all default exercises
            for exerciseData in defaultExercises {
                _ = Exercise.create(
                    context: context,
                    name: exerciseData.name,
                    muscleGroup: exerciseData.muscleGroup,
                    category: exerciseData.category,
                    description: exerciseData.description,
                    instructions: exerciseData.instructions,
                    isCustom: false
                )
            }

            try context.save()
            print("Successfully populated \(defaultExercises.count) default exercises")

        } catch {
            print("Failed to populate default exercises: \(error.localizedDescription)")
        }
    }
}
