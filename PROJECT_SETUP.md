# Workout Tracker - Project Setup Guide

This guide provides detailed steps to set up the Workout Tracker project in Xcode, as the files were created via command line and need to be properly integrated into the Xcode project.

## Quick Start

If you're familiar with Xcode, here's the quick version:
1. Open `SuperCool.xcodeproj` in Xcode
2. Add all new Swift files and folders to the project
3. Remove references to old UIKit files (AppDelegate, ViewController, Main.storyboard)
4. Build and run

## Detailed Setup Instructions

### Step 1: Open the Project

```bash
cd ios-course-super-cool-app
open SuperCool.xcodeproj
```

### Step 2: Add New Files to Xcode Project

The following files and folders need to be added to the Xcode project:

#### Method A: Add folders via Xcode (Recommended)

1. In Xcode's Project Navigator (left sidebar), right-click on the **SuperCool** folder (blue icon)
2. Select **"Add Files to SuperCool..."**
3. Navigate to the `SuperCool` folder in your file system
4. Select the following folders and files:
   - `Core/` folder
   - `Models/` folder
   - `ViewModels/` folder
   - `Views/` folder
   - `Utilities/` folder
   - `WorkoutTrackerApp.swift`
   - `WorkoutTracker.xcdatamodeld/`

5. **Important**: In the dialog that appears:
   - ✅ Check **"Create groups"**
   - ❌ Uncheck **"Copy items if needed"** (files are already in place)
   - ✅ Check your target name (SuperCool)
   - Click **Add**

#### Method B: Drag and drop

Alternatively, you can drag and drop the folders from Finder into Xcode's Project Navigator. Make sure to:
- Choose **"Create groups"** (not folder references)
- Uncheck **"Copy items if needed"**

### Step 3: Verify Files Were Added

After adding files, your Project Navigator should look like this:

```
SuperCool
├── Core
│   └── PersistenceController.swift
├── Models
│   ├── Exercise+CoreDataClass.swift
│   ├── Exercise+CoreDataProperties.swift
│   ├── Workout+CoreDataClass.swift
│   ├── Workout+CoreDataProperties.swift
│   ├── WorkoutExercise+CoreDataClass.swift
│   ├── WorkoutExercise+CoreDataProperties.swift
│   ├── BodyMeasurement+CoreDataClass.swift
│   ├── BodyMeasurement+CoreDataProperties.swift
│   ├── WorkoutTemplate+CoreDataClass.swift
│   ├── WorkoutTemplate+CoreDataProperties.swift
│   ├── TemplateExercise+CoreDataClass.swift
│   └── TemplateExercise+CoreDataProperties.swift
├── ViewModels
│   ├── WorkoutViewModel.swift
│   └── ExerciseViewModel.swift
├── Views
│   ├── ContentView.swift
│   ├── WorkoutListView.swift
│   ├── WorkoutDetailView.swift
│   ├── CreateWorkoutView.swift
│   ├── AddExerciseToWorkoutView.swift
│   ├── ExerciseLibraryView.swift
│   ├── ExerciseDetailView.swift
│   ├── CreateExerciseView.swift
│   ├── ExerciseSelectorView.swift
│   ├── RestTimerView.swift
│   ├── ProgressView.swift
│   ├── AddBodyMeasurementView.swift
│   ├── SettingsView.swift
│   └── SearchBar.swift
├── Utilities
│   ├── ExerciseLibrary.swift
│   ├── RestTimer.swift
│   └── DataExporter.swift
├── WorkoutTrackerApp.swift
├── WorkoutTracker.xcdatamodeld
│   └── WorkoutTracker.xcdatamodel
│       └── contents
├── AppDelegate.swift (can be removed)
├── ViewController.swift (can be removed)
├── Assets.xcassets
├── LaunchScreen.storyboard
└── Info.plist
```

### Step 4: Configure Core Data Model

1. Click on `WorkoutTracker.xcdatamodeld` in the Project Navigator
2. You should see the Core Data model editor with 6 entities:
   - Exercise
   - Workout
   - WorkoutExercise
   - BodyMeasurement
   - WorkoutTemplate
   - TemplateExercise

3. For **each entity**, click on it and then:
   - Open the **Data Model Inspector** (right sidebar, third icon)
   - Under **Codegen**, select **"Manual/None"**
   - This is important because we've manually created the Core Data classes

### Step 5: Update Build Settings (if needed)

1. Select the project (blue icon) in Project Navigator
2. Select the **SuperCool** target
3. Go to **Build Settings** tab
4. Search for "Swift Language Version"
5. Ensure it's set to **Swift 5** or later

### Step 6: Remove Old UIKit Files (Optional but Recommended)

Since the app now uses SwiftUI, you can remove the old UIKit files:

1. Right-click on `AppDelegate.swift` → **Delete** → **Move to Trash**
2. Right-click on `ViewController.swift` → **Delete** → **Move to Trash**
3. Right-click on `Main.storyboard` (if it exists) → **Delete** → **Move to Trash**

Don't worry - the Info.plist has already been updated to remove references to these files.

### Step 7: Verify Info.plist

The Info.plist should already be updated, but verify that:
- `UIMainStoryboardFile` key is removed (or doesn't exist)
- `CFBundleName` is set to "Workout Tracker"
- `UIApplicationSceneManifest` is present

### Step 8: Build the Project

1. Select a simulator or device (iPhone 14 or later recommended)
2. Press `Cmd + B` to build
3. Fix any build errors (see Troubleshooting section below)

### Step 9: Run the App

1. Press `Cmd + R` to run
2. The app should launch with the Workouts tab
3. The exercise library should be automatically populated with 20+ exercises

## Troubleshooting Common Issues

### Issue 1: "No such module 'CoreData'" or similar import errors

**Solution**: Clean the build folder
```
Product → Clean Build Folder (Shift + Cmd + K)
```
Then rebuild (Cmd + B)

### Issue 2: "Cannot find type 'Exercise' in scope"

**Cause**: Core Data model files not added to target

**Solution**:
1. Select each Core Data model file in Project Navigator
2. Check the **File Inspector** (right sidebar, first icon)
3. Under **Target Membership**, ensure **SuperCool** is checked

### Issue 3: Core Data entity class not found at runtime

**Cause**: Codegen setting is incorrect

**Solution**:
1. Open `WorkoutTracker.xcdatamodeld`
2. Select each entity
3. In Data Model Inspector, set Codegen to **"Manual/None"**

### Issue 4: "Use of unresolved identifier 'WorkoutTrackerApp'"

**Cause**: Main app file not added or not set as target

**Solution**:
1. Make sure `WorkoutTrackerApp.swift` is in the project
2. Check its Target Membership in File Inspector
3. Verify it has the `@main` attribute

### Issue 5: Charts not displaying

**Cause**: Swift Charts requires iOS 16.0+

**Solution**: If targeting iOS 14/15, you may need to:
1. Conditionally compile chart code
2. Or update deployment target to iOS 16.0+

To update deployment target:
1. Select project in Navigator
2. Select target
3. General tab → Minimum Deployments → set to iOS 16.0

### Issue 6: Preview crashes or doesn't work

**Solution**:
1. Make sure you're using a simulator with iOS 14.0+
2. Try `Editor → Canvas → Restart Canvas`
3. If persistent, try `Cmd + Option + P` to refresh
4. Clean build folder and rebuild

### Issue 7: "Multiple commands produce" error

**Cause**: Files added multiple times

**Solution**:
1. Select the project in Navigator
2. Select the target
3. Go to **Build Phases** tab
4. Expand **"Compile Sources"**
5. Look for duplicate files and remove them

## Verifying Everything Works

After setup, verify these features:

### 1. Exercise Library
- Go to Exercises tab
- Should see 20+ pre-loaded exercises
- Try searching for "bench"
- Try filtering by muscle group

### 2. Create a Workout
- Go to Workouts tab
- Tap + button
- Create a workout
- Add exercises
- Verify it appears in the list

### 3. Rest Timer
- Create/open a workout
- Add an exercise
- Tap the timer icon
- Verify countdown works

### 4. Progress Charts
- Go to Progress tab
- Should see statistics (even if zero)
- Charts will show once you have workout data

### 5. Data Export
- Go to More tab
- Tap Export Data
- Choose CSV or PDF
- Verify share sheet appears

## Optional: Xcode Project Organization

For better organization, you can create groups in Xcode:

1. Right-click project root → New Group
2. Name it appropriately (e.g., "App", "Features", etc.)
3. Drag files into groups
4. This is cosmetic but helps with navigation

## Next Steps

After successful setup:

1. **Read the README.md** for app usage instructions
2. **Explore the code** - files are well-commented
3. **Customize** - add your own exercises or features
4. **Test on device** - works better than simulator for gestures
5. **Share** - export your workout data

## Getting Help

If you encounter issues:

1. Check this troubleshooting guide
2. Review the README.md
3. Check Xcode's Issue Navigator (Cmd + 5) for detailed errors
4. Clean build folder and restart Xcode
5. Open an issue on GitHub with:
   - Xcode version
   - iOS deployment target
   - Full error message
   - Steps to reproduce

## Project Configuration Reference

### Minimum Requirements
- **Xcode**: 14.0+
- **iOS Deployment Target**: 14.0+ (16.0+ for Charts)
- **Swift**: 5.0+

### Frameworks Used
- SwiftUI (built-in)
- Core Data (built-in)
- Swift Charts (built-in, iOS 16+)
- Combine (built-in)
- PDFKit (built-in)
- AVFoundation (built-in)

### Build Configuration
- No external dependencies (no CocoaPods/SPM needed)
- All frameworks are part of iOS SDK
- No special build flags required

## Success Checklist

Before considering setup complete:

- [ ] All Swift files added to project
- [ ] Files show in Project Navigator
- [ ] Core Data model properly configured
- [ ] All files have target membership
- [ ] Project builds without errors (Cmd + B)
- [ ] App runs in simulator (Cmd + R)
- [ ] Exercise library populated on first launch
- [ ] Can create a workout
- [ ] Timer works
- [ ] Can export data

---

**Setup complete!** You now have a fully functional iOS workout tracking app. Enjoy tracking your fitness journey!
