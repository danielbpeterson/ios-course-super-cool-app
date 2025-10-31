# Workout Tracker iOS App

A comprehensive iOS workout tracking application built with SwiftUI and Core Data. Track your fitness journey with detailed workout logs, exercise library, progress visualization, and more.

![iOS](https://img.shields.io/badge/iOS-14.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.0+-orange.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-2.0+-green.svg)

## Features

### Core Functionality
- **Workout Logging**: Create and track workouts with detailed exercise information
  - Exercise name, sets, reps, weight, and notes
  - Rest timer between sets
  - Automatic volume calculation (sets × reps × weight)

- **Exercise Library**: Pre-loaded with 20+ common exercises
  - Organized by muscle group (Chest, Back, Legs, Shoulders, Arms, Core)
  - Categorized by type (Compound, Isolation, Bodyweight, etc.)
  - Detailed instructions for proper form
  - Create custom exercises

- **Progress Tracking**: Visualize your fitness journey
  - Interactive charts showing volume trends over time
  - Workout statistics (count, total volume, average duration)
  - Time range filters (week, month, 3 months, year)
  - Body measurement tracking

- **Rest Timer**: Built-in countdown timer for rest periods
  - Customizable duration (30s, 45s, 60s, 90s, 2m, 3m)
  - Add/remove time on the fly (+15s/-15s)
  - Visual progress ring
  - Sound notification when complete

- **Data Export**: Export your workout data
  - CSV format for spreadsheet analysis
  - PDF format for printed records
  - Share via iOS share sheet

### Additional Features
- **Search & Filter**: Quickly find exercises and workouts
- **Body Measurements**: Track weight, chest, waist, and hip measurements
- **Workout Templates**: Save and reuse workout routines
- **iPad Support**: Optimized layouts for both iPhone and iPad
- **Dark Mode**: Full support for iOS dark mode

## Architecture

### Technology Stack
- **SwiftUI**: Modern declarative UI framework
- **Core Data**: Local data persistence
- **Swift Charts**: Native charting for progress visualization
- **Combine**: Reactive programming for data flow
- **MVVM Pattern**: Separation of concerns with ViewModels

### Project Structure
```
SuperCool/
├── Core/
│   └── PersistenceController.swift       # Core Data stack
├── Models/
│   ├── Exercise+CoreData*.swift          # Exercise entity
│   ├── Workout+CoreData*.swift           # Workout entity
│   ├── WorkoutExercise+CoreData*.swift   # Exercise-Workout junction
│   ├── BodyMeasurement+CoreData*.swift   # Body measurements
│   ├── WorkoutTemplate+CoreData*.swift   # Workout templates
│   └── TemplateExercise+CoreData*.swift  # Template exercises
├── ViewModels/
│   ├── WorkoutViewModel.swift            # Workout business logic
│   └── ExerciseViewModel.swift           # Exercise business logic
├── Views/
│   ├── ContentView.swift                 # Main tab navigation
│   ├── WorkoutListView.swift             # Workout list
│   ├── WorkoutDetailView.swift           # Workout details
│   ├── CreateWorkoutView.swift           # New workout form
│   ├── AddExerciseToWorkoutView.swift    # Add exercise to workout
│   ├── ExerciseLibraryView.swift         # Exercise library
│   ├── ExerciseDetailView.swift          # Exercise details
│   ├── CreateExerciseView.swift          # New custom exercise
│   ├── ExerciseSelectorView.swift        # Exercise picker
│   ├── RestTimerView.swift               # Rest timer
│   ├── ProgressView.swift                # Progress dashboard
│   ├── AddBodyMeasurementView.swift      # Add measurements
│   ├── SettingsView.swift                # Settings & export
│   └── SearchBar.swift                   # Reusable search bar
├── Utilities/
│   ├── ExerciseLibrary.swift             # Pre-defined exercises
│   ├── RestTimer.swift                   # Timer logic
│   └── DataExporter.swift                # CSV/PDF export
├── WorkoutTracker.xcdatamodeld/          # Core Data model
├── WorkoutTrackerApp.swift               # App entry point
└── Info.plist                            # App configuration
```

### Core Data Model

The app uses a normalized Core Data schema with the following entities:

**Exercise**
- `id`: UUID (Primary Key)
- `name`: String (Required)
- `muscleGroup`: String (Optional)
- `category`: String (Optional)
- `exerciseDescription`: String (Optional)
- `instructions`: String (Optional)
- `isCustom`: Bool (Differentiates user-created exercises)

**Workout**
- `id`: UUID (Primary Key)
- `title`: String (Required)
- `date`: Date (Required)
- `duration`: Int32 (Seconds)
- `notes`: String (Optional)
- Relationship: `exercises` → WorkoutExercise (One-to-Many)

**WorkoutExercise** (Junction Table)
- `id`: UUID (Primary Key)
- `sets`: Int16 (Required)
- `reps`: Int16 (Required)
- `weight`: Double (Required)
- `order`: Int16 (For ordering exercises in workout)
- `restTime`: Int32 (Rest duration in seconds)
- `notes`: String (Optional)
- Relationships:
  - `exercise` → Exercise (Many-to-One)
  - `workout` → Workout (Many-to-One)

**BodyMeasurement**
- `id`: UUID (Primary Key)
- `date`: Date (Required)
- `weight`: Double (Required)
- `chest`: Double (Optional)
- `waist`: Double (Optional)
- `hips`: Double (Optional)
- `notes`: String (Optional)

**WorkoutTemplate**
- `id`: UUID (Primary Key)
- `name`: String (Required)
- `category`: String (Optional)
- `templateDescription`: String (Optional)
- Relationship: `exercises` → TemplateExercise (One-to-Many)

**TemplateExercise**
- Similar to WorkoutExercise but for templates
- Links to Exercise and WorkoutTemplate

## Getting Started

### Requirements
- Xcode 14.0 or later
- iOS 14.0+ deployment target
- Swift 5.0+

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/danielbpeterson/ios-course-super-cool-app.git
   cd ios-course-super-cool-app
   ```

2. **Open in Xcode**
   ```bash
   open SuperCool.xcodeproj
   ```

3. **Add new files to Xcode project**

   Since many new Swift files were created, you'll need to add them to the Xcode project:

   a. In Xcode, right-click on the `SuperCool` folder in the Project Navigator

   b. Select "Add Files to SuperCool..."

   c. Navigate to the `SuperCool` directory and add the following folders:
      - `Core/`
      - `Models/`
      - `ViewModels/`
      - `Views/`
      - `Utilities/`
      - `WorkoutTrackerApp.swift`
      - `WorkoutTracker.xcdatamodeld/`

   d. Make sure "Copy items if needed" is **unchecked** (files are already in place)

   e. Ensure "Create groups" is selected

   f. Ensure your target is checked

4. **Update the Core Data Model in Xcode**

   The Core Data model file has been created. To ensure it's properly configured:

   a. Select `WorkoutTracker.xcdatamodeld` in Project Navigator

   b. Verify all entities are present (Exercise, Workout, WorkoutExercise, BodyMeasurement, WorkoutTemplate, TemplateExercise)

   c. For each entity, set the Codegen to "Manual/None" (in the Data Model Inspector)

   This is because we've manually created the Core Data classes

5. **Remove old UIKit files** (optional but recommended)

   The app now uses SwiftUI, so you can remove:
   - `ViewController.swift`
   - `Main.storyboard` (if it exists)
   - The old `AppDelegate.swift` can be kept or removed

6. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` or click the Run button
   - The app will launch with a pre-populated exercise library

### First Launch

On first launch, the app will automatically:
- Initialize the Core Data store
- Populate the exercise library with 20+ common exercises
- Display the workout list (which will be empty initially)

## Usage Guide

### Creating Your First Workout

1. **Start a New Workout**
   - Tap the **Workouts** tab
   - Tap the **+** button in the navigation bar
   - Enter a workout title (e.g., "Chest Day", "Full Body")
   - Select the date and time
   - Optionally add notes

2. **Add Exercises**
   - In the workout detail view, tap **"Add Exercise"**
   - Browse or search the exercise library
   - Select an exercise
   - Enter sets, reps, and weight
   - Set rest time between sets (default 60s)
   - Optionally add exercise-specific notes
   - Tap **Save**

3. **Using the Rest Timer**
   - In the workout detail view, tap the timer icon on any exercise
   - Select your desired rest duration
   - Tap **Start** to begin countdown
   - Use +15s/-15s buttons to adjust time
   - Timer will alert you when rest is complete

4. **Complete Your Workout**
   - Review your exercises
   - Check the summary statistics (total volume, exercise count)
   - Edit any exercises if needed

### Managing Exercises

**Browse Exercise Library**
- Tap the **Exercises** tab
- Browse all available exercises
- Filter by muscle group using the chips at the top
- Search by exercise name or muscle group

**View Exercise Details**
- Tap any exercise to view:
  - Full description
  - Step-by-step instructions
  - Exercise category and muscle group
  - History of when you've used it

**Create Custom Exercise**
- Tap the **+** button in the Exercises tab
- Enter exercise name (required)
- Select muscle group and category
- Add description and instructions
- Your custom exercise will be marked with a star ⭐

### Tracking Progress

**View Statistics**
- Tap the **Progress** tab
- Select time range (Week, Month, 3 Months, Year)
- View key metrics:
  - Total workouts completed
  - Total volume lifted
  - Average workout duration

**Volume Trends**
- Interactive chart shows volume over time
- Helps identify training patterns and progress

**Body Measurements**
- Tap the **+** button in the measurements section
- Enter weight (required)
- Optionally add chest, waist, and hip measurements
- Track changes over time

### Exporting Data

1. Tap the **More** tab
2. Tap **"Export Data"**
3. Choose format:
   - **CSV**: Opens in spreadsheet apps, great for analysis
   - **PDF**: Creates formatted document, great for printing
4. Use the iOS share sheet to save or send

## Advanced Features

### Workout Templates (Coming Soon)
Create reusable workout templates for:
- Specific training programs
- Different fitness goals
- Quick workout starts

### Apple Health Integration (Future Enhancement)
Potential integration with HealthKit for:
- Syncing body weight
- Recording workout sessions
- Sharing with other health apps

### iCloud Sync (Future Enhancement)
Sync data across multiple devices

## Troubleshooting

### App Won't Build

**Problem**: Build errors related to Core Data
**Solution**:
1. Ensure all Core Data model files are added to target
2. Check that entity names match in `.xcdatamodeld` and Swift files
3. Clean build folder (Cmd + Shift + K) and rebuild

**Problem**: Missing SwiftUI previews
**Solution**:
- Previews require iOS 14.0+ simulator
- Try restarting Xcode if previews don't load

### Data Issues

**Problem**: Exercise library is empty
**Solution**:
- Delete and reinstall the app
- Library populates automatically on first launch

**Problem**: Core Data errors
**Solution**:
- The app uses automatic migration
- If persistent, delete app and reinstall (data will be lost)

### Performance

**Problem**: App is slow with many workouts
**Solution**:
- Export old data
- Consider archiving very old workouts
- Core Data is optimized for reasonable dataset sizes

## Contributing

This is a course project, but suggestions and improvements are welcome!

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Future Enhancements

Potential features for future versions:
- [ ] Apple Health integration
- [ ] iCloud sync
- [ ] Workout video library
- [ ] Exercise photos
- [ ] Personal records tracking
- [ ] Plate calculator for barbell loading
- [ ] Workout sharing with friends
- [ ] Apple Watch app
- [ ] Siri Shortcuts integration
- [ ] Widget support
- [ ] Exercise superset support
- [ ] Training programs and periodization
- [ ] Form check video recording
- [ ] Exercise variation suggestions

## License

This project is available for educational purposes. See the repository for details.

## Acknowledgments

- Built as part of an iOS development course
- Exercise library compiled from common fitness resources
- Uses Apple's native frameworks (SwiftUI, Core Data, Charts)

## Support

For questions or issues:
- Open an issue on GitHub
- Review the troubleshooting section above
- Check Apple's SwiftUI documentation for framework questions

---

**Built with ❤️ using SwiftUI**

*Last Updated: October 2025*
