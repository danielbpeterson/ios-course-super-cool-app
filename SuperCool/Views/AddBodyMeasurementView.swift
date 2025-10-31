//
//  AddBodyMeasurementView.swift
//  SuperCool - Workout Tracker
//
//  View for adding body measurements
//

import SwiftUI

struct AddBodyMeasurementView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    @State private var date = Date()
    @State private var weight: Double = 0
    @State private var chest: Double = 0
    @State private var waist: Double = 0
    @State private var hips: Double = 0
    @State private var notes = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Date")) {
                    DatePicker("Date", selection: $date, displayedComponents: [.date])
                }

                Section(header: Text("Weight (Required)")) {
                    HStack {
                        TextField("Weight", value: $weight, format: .number)
                            .keyboardType(.decimalPad)
                        Text("lbs")
                            .foregroundColor(.secondary)
                    }
                }

                Section(header: Text("Body Measurements (Optional)")) {
                    HStack {
                        Text("Chest")
                        Spacer()
                        TextField("0", value: $chest, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("inches")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Waist")
                        Spacer()
                        TextField("0", value: $waist, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("inches")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Hips")
                        Spacer()
                        TextField("0", value: $hips, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("inches")
                            .foregroundColor(.secondary)
                    }
                }

                Section(header: Text("Notes (Optional)")) {
                    TextEditor(text: $notes)
                        .frame(height: 80)
                }
            }
            .navigationTitle("Add Measurement")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveMeasurement()
                    }
                    .disabled(weight <= 0)
                }
            }
        }
    }

    private func saveMeasurement() {
        _ = BodyMeasurement.create(
            context: viewContext,
            weight: weight,
            date: date,
            chest: chest > 0 ? chest : nil,
            waist: waist > 0 ? waist : nil,
            hips: hips > 0 ? hips : nil,
            notes: notes.isEmpty ? nil : notes
        )

        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Failed to save measurement: \(error.localizedDescription)")
        }
    }
}

struct AddBodyMeasurementView_Previews: PreviewProvider {
    static var previews: some View {
        AddBodyMeasurementView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
