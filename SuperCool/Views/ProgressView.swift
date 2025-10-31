//
//  ProgressView.swift
//  SuperCool - Workout Tracker
//
//  View displaying workout progress and statistics
//

import SwiftUI
import CoreData
import Charts

struct ProgressView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Workout.date, ascending: false)],
        animation: .default)
    private var workouts: FetchedResults<Workout>

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \BodyMeasurement.date, ascending: false)],
        animation: .default)
    private var measurements: FetchedResults<BodyMeasurement>

    @State private var selectedTimeRange: TimeRange = .month
    @State private var showingAddMeasurement = false

    enum TimeRange: String, CaseIterable {
        case week = "Week"
        case month = "Month"
        case threeMonths = "3 Months"
        case year = "Year"

        var days: Int {
            switch self {
            case .week: return 7
            case .month: return 30
            case .threeMonths: return 90
            case .year: return 365
            }
        }
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Time Range Selector
                    Picker("Time Range", selection: $selectedTimeRange) {
                        ForEach(TimeRange.allCases, id: \.self) { range in
                            Text(range.rawValue).tag(range)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding()

                    // Workout Statistics
                    workoutStatisticsSection

                    // Volume Chart
                    volumeChartSection

                    // Body Measurements
                    bodyMeasurementsSection

                    // Recent Workouts Summary
                    recentWorkoutsSummary
                }
            }
            .navigationTitle("Progress")
            .sheet(isPresented: $showingAddMeasurement) {
                AddBodyMeasurementView()
                    .environment(\.managedObjectContext, viewContext)
            }
        }
    }

    private var workoutStatisticsSection: some View {
        let filteredWorkouts = getFilteredWorkouts()
        let totalWorkouts = filteredWorkouts.count
        let totalVolume = filteredWorkouts.reduce(0.0) { $0 + $1.totalVolume }
        let avgDuration = filteredWorkouts.isEmpty ? 0 : filteredWorkouts.reduce(0) { $0 + $1.duration } / Int32(filteredWorkouts.count)

        return VStack(alignment: .leading, spacing: 12) {
            Text("Statistics")
                .font(.headline)
                .padding(.horizontal)

            HStack(spacing: 12) {
                StatCard(
                    title: "Workouts",
                    value: "\(totalWorkouts)",
                    icon: "dumbbell.fill",
                    color: .blue
                )

                StatCard(
                    title: "Total Volume",
                    value: String(format: "%.0f lbs", totalVolume),
                    icon: "chart.bar.fill",
                    color: .green
                )

                StatCard(
                    title: "Avg Duration",
                    value: "\(avgDuration / 60)m",
                    icon: "clock.fill",
                    color: .orange
                )
            }
            .padding(.horizontal)
        }
    }

    private var volumeChartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Volume Trend")
                .font(.headline)
                .padding(.horizontal)

            let chartData = getVolumeChartData()

            if !chartData.isEmpty {
                Chart {
                    ForEach(chartData, id: \.date) { item in
                        BarMark(
                            x: .value("Date", item.date, unit: .day),
                            y: .value("Volume", item.volume)
                        )
                        .foregroundStyle(.blue.gradient)
                    }
                }
                .frame(height: 200)
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                .padding(.horizontal)
            } else {
                Text("No workout data available")
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
            }
        }
    }

    private var bodyMeasurementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Body Measurements")
                    .font(.headline)
                Spacer()
                Button(action: { showingAddMeasurement = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                }
            }
            .padding(.horizontal)

            if let latest = measurements.first {
                VStack(spacing: 8) {
                    HStack {
                        MeasurementCard(title: "Weight", value: String(format: "%.1f lbs", latest.weight))
                        if latest.chest > 0 {
                            MeasurementCard(title: "Chest", value: String(format: "%.1f\"", latest.chest))
                        }
                    }
                    HStack {
                        if latest.waist > 0 {
                            MeasurementCard(title: "Waist", value: String(format: "%.1f\"", latest.waist))
                        }
                        if latest.hips > 0 {
                            MeasurementCard(title: "Hips", value: String(format: "%.1f\"", latest.hips))
                        }
                    }
                }
                .padding(.horizontal)

                Text("Last updated: \(latest.date, style: .date)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)
            } else {
                Text("No measurements recorded yet")
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)
            }
        }
    }

    private var recentWorkoutsSummary: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Activity")
                .font(.headline)
                .padding(.horizontal)

            ForEach(Array(workouts.prefix(5)), id: \.id) { workout in
                NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(workout.title)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                            Text(workout.date, style: .date)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("\(workout.exercisesArray.count) exercises")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(String(format: "%.0f lbs", workout.totalVolume))
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
            }
            .padding(.horizontal)
        }
    }

    private func getFilteredWorkouts() -> [Workout] {
        let startDate = Calendar.current.date(byAdding: .day, value: -selectedTimeRange.days, to: Date()) ?? Date()
        return workouts.filter { $0.date >= startDate }
    }

    private func getVolumeChartData() -> [(date: Date, volume: Double)] {
        let filteredWorkouts = getFilteredWorkouts()
        var data: [(Date, Double)] = []

        for workout in filteredWorkouts {
            data.append((workout.date, workout.totalVolume))
        }

        return data.sorted { $0.0 < $1.0 }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

struct MeasurementCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

struct ProgressView_Previews: PreviewProvider {
    static var previews: some View {
        ProgressView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
