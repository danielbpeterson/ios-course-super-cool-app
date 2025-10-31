//
//  ExerciseLibraryView.swift
//  SuperCool - Workout Tracker
//
//  View displaying the exercise library with search and filtering
//

import SwiftUI
import CoreData

struct ExerciseLibraryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: ExerciseViewModel
    @State private var showingCreateExercise = false
    @State private var selectedMuscleGroup: String?

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = StateObject(wrappedValue: ExerciseViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search bar
                SearchBar(text: $viewModel.searchText, placeholder: "Search exercises...")

                // Muscle group filter
                if !viewModel.muscleGroups.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            FilterChip(
                                title: "All",
                                isSelected: selectedMuscleGroup == nil,
                                action: {
                                    selectedMuscleGroup = nil
                                    viewModel.selectedMuscleGroup = nil
                                }
                            )

                            ForEach(viewModel.muscleGroups, id: \.self) { group in
                                FilterChip(
                                    title: group,
                                    isSelected: selectedMuscleGroup == group,
                                    action: {
                                        selectedMuscleGroup = group
                                        viewModel.selectedMuscleGroup = group
                                    }
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                    }
                    .background(Color(.systemGray6))
                }

                // Exercise list
                List {
                    ForEach(viewModel.filteredExercises) { exercise in
                        NavigationLink(destination: ExerciseDetailView(exercise: exercise)) {
                            ExerciseRowView(exercise: exercise)
                        }
                    }
                    .onDelete(perform: deleteExercises)
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Exercise Library")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingCreateExercise = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingCreateExercise) {
                CreateExerciseView()
                    .environment(\.managedObjectContext, viewContext)
            }
            .onAppear {
                viewModel.fetchExercises()
            }
        }
    }

    private func deleteExercises(at offsets: IndexSet) {
        for index in offsets {
            let exercise = viewModel.filteredExercises[index]
            if exercise.isCustom {
                viewModel.deleteExercise(exercise)
            }
        }
    }
}

struct ExerciseRowView: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(exercise.name)
                    .font(.headline)

                if exercise.isCustom {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundColor(.yellow)
                }
            }

            HStack {
                if let muscleGroup = exercise.muscleGroup {
                    Text(muscleGroup)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(4)
                }

                if let category = exercise.category {
                    Text(category)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}

struct ExerciseLibraryView_Previews: PreviewProvider {
    static var previews: some View {
        ExerciseLibraryView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
