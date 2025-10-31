//
//  WorkoutListView.swift
//  SuperCool - Workout Tracker
//
//  View displaying list of all workouts with search
//

import SwiftUI
import CoreData

struct WorkoutListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: WorkoutViewModel
    @State private var showingCreateWorkout = false

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = StateObject(wrappedValue: WorkoutViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            VStack {
                // Search bar
                SearchBar(text: $viewModel.searchText, placeholder: "Search workouts...")

                // Workout list
                List {
                    ForEach(viewModel.filteredWorkouts) { workout in
                        NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                            WorkoutRowView(workout: workout)
                        }
                    }
                    .onDelete(perform: deleteWorkouts)
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Workouts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingCreateWorkout = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingCreateWorkout) {
                CreateWorkoutView()
                    .environment(\.managedObjectContext, viewContext)
            }
            .onAppear {
                viewModel.fetchWorkouts()
            }
        }
    }

    private func deleteWorkouts(at offsets: IndexSet) {
        for index in offsets {
            let workout = viewModel.filteredWorkouts[index]
            viewModel.deleteWorkout(workout)
        }
    }
}

struct WorkoutRowView: View {
    let workout: Workout

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(workout.title)
                .font(.headline)

            HStack {
                Text(workout.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)

                if workout.duration > 0 {
                    Text("•")
                        .foregroundColor(.secondary)
                    Text(workout.durationFormatted)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if !workout.exercisesArray.isEmpty {
                    Text("•")
                        .foregroundColor(.secondary)
                    Text("\(workout.exercisesArray.count) exercises")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct WorkoutListView_Previews: PreviewProvider {
    static var previews: some View {
        WorkoutListView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
