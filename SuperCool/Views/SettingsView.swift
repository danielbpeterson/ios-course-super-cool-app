//
//  SettingsView.swift
//  SuperCool - Workout Tracker
//
//  Settings and additional features view
//

import SwiftUI
import CoreData

struct SettingsView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Workout.date, ascending: false)],
        animation: .default)
    private var workouts: FetchedResults<Workout>

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \BodyMeasurement.date, ascending: false)],
        animation: .default)
    private var measurements: FetchedResults<BodyMeasurement>

    @State private var showingExportOptions = false
    @State private var showingShareSheet = false
    @State private var exportURL: URL?

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Data")) {
                    Button(action: { showingExportOptions = true }) {
                        Label("Export Data", systemImage: "square.and.arrow.up")
                    }

                    NavigationLink(destination: BodyMeasurementsHistoryView()) {
                        Label("Body Measurements History", systemImage: "chart.xyaxis.line")
                    }

                    NavigationLink(destination: WorkoutTemplatesView()) {
                        Label("Workout Templates", systemImage: "doc.on.doc")
                    }
                }

                Section(header: Text("Statistics")) {
                    HStack {
                        Text("Total Workouts")
                        Spacer()
                        Text("\(workouts.count)")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Total Measurements")
                        Spacer()
                        Text("\(measurements.count)")
                            .foregroundColor(.secondary)
                    }

                    let totalVolume = workouts.reduce(0.0) { $0 + $1.totalVolume }
                    HStack {
                        Text("Lifetime Volume")
                        Spacer()
                        Text(String(format: "%.0f lbs", totalVolume))
                            .foregroundColor(.secondary)
                    }
                }

                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    Link(destination: URL(string: "https://github.com")!) {
                        Label("View on GitHub", systemImage: "link")
                    }
                }
            }
            .navigationTitle("More")
            .actionSheet(isPresented: $showingExportOptions) {
                ActionSheet(
                    title: Text("Export Data"),
                    message: Text("Choose export format"),
                    buttons: [
                        .default(Text("Export as CSV")) {
                            exportAsCSV()
                        },
                        .default(Text("Export as PDF")) {
                            exportAsPDF()
                        },
                        .cancel()
                    ]
                )
            }
            .sheet(isPresented: $showingShareSheet) {
                if let url = exportURL {
                    ShareSheet(activityItems: [url])
                }
            }
        }
    }

    private func exportAsCSV() {
        if let url = DataExporter.exportToCSV(workouts: Array(workouts)) {
            exportURL = url
            showingShareSheet = true
        }
    }

    private func exportAsPDF() {
        if let url = DataExporter.exportToPDF(workouts: Array(workouts)) {
            exportURL = url
            showingShareSheet = true
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct BodyMeasurementsHistoryView: View {
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \BodyMeasurement.date, ascending: false)],
        animation: .default)
    private var measurements: FetchedResults<BodyMeasurement>

    var body: some View {
        List {
            ForEach(measurements) { measurement in
                VStack(alignment: .leading, spacing: 8) {
                    Text(measurement.date, style: .date)
                        .font(.headline)

                    HStack {
                        Text("Weight: \(String(format: "%.1f", measurement.weight)) lbs")
                            .font(.subheadline)

                        if measurement.chest > 0 {
                            Text("Chest: \(String(format: "%.1f", measurement.chest))\"")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    if let notes = measurement.notes, !notes.isEmpty {
                        Text(notes)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle("Measurement History")
    }
}

struct WorkoutTemplatesView: View {
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \WorkoutTemplate.name, ascending: true)],
        animation: .default)
    private var templates: FetchedResults<WorkoutTemplate>

    var body: some View {
        List {
            if templates.isEmpty {
                Text("No workout templates yet")
                    .foregroundColor(.secondary)
            } else {
                ForEach(templates) { template in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(template.name)
                            .font(.headline)

                        if let description = template.templateDescription {
                            Text(description)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        Text("\(template.exercisesArray.count) exercises")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("Workout Templates")
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
