//
//  DataExporter.swift
//  SuperCool - Workout Tracker
//
//  Utilities for exporting workout data to CSV and PDF
//

import Foundation
import UIKit
import PDFKit

class DataExporter {

    /// Export workouts to CSV format
    static func exportToCSV(workouts: [Workout]) -> URL? {
        var csvString = "Date,Workout Title,Duration (min),Exercise,Sets,Reps,Weight,Volume,Notes\n"

        for workout in workouts {
            let dateFormatter = DateFormatter()
            dateFormatter.dateStyle = .medium
            dateFormatter.timeStyle = .short
            let dateString = dateFormatter.string(from: workout.date)
            let duration = workout.duration / 60

            for exercise in workout.exercisesArray {
                let exerciseName = exercise.exercise?.name ?? "Unknown"
                let volume = exercise.volume
                let notes = exercise.notes?.replacingOccurrences(of: ",", with: ";") ?? ""

                let row = "\(dateString),\(workout.title),\(duration),\(exerciseName),\(exercise.sets),\(exercise.reps),\(exercise.weight),\(volume),\(notes)\n"
                csvString.append(row)
            }
        }

        // Save to temporary file
        let fileName = "workout_export_\(Date().timeIntervalSince1970).csv"
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileURL = tempDirectory.appendingPathComponent(fileName)

        do {
            try csvString.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Failed to export CSV: \(error.localizedDescription)")
            return nil
        }
    }

    /// Export workouts to PDF format
    static func exportToPDF(workouts: [Workout]) -> URL? {
        let pdfMetaData = [
            kCGPDFContextCreator: "Workout Tracker",
            kCGPDFContextTitle: "Workout History"
        ]
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = pdfMetaData as [String: Any]

        let pageWidth = 8.5 * 72.0
        let pageHeight = 11 * 72.0
        let pageRect = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)
        let margin: CGFloat = 40

        let renderer = UIGraphicsPDFRenderer(bounds: pageRect, format: format)

        let fileName = "workout_export_\(Date().timeIntervalSince1970).pdf"
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileURL = tempDirectory.appendingPathComponent(fileName)

        do {
            try renderer.writePDF(to: fileURL) { context in
                var yPosition: CGFloat = margin
                let dateFormatter = DateFormatter()
                dateFormatter.dateStyle = .medium
                dateFormatter.timeStyle = .short

                for workout in workouts {
                    // Check if we need a new page
                    if yPosition > pageHeight - margin - 100 {
                        context.beginPage()
                        yPosition = margin
                    }

                    // Draw workout title
                    let titleAttributes: [NSAttributedString.Key: Any] = [
                        .font: UIFont.boldSystemFont(ofSize: 16)
                    ]
                    let title = "\(workout.title) - \(dateFormatter.string(from: workout.date))"
                    title.draw(at: CGPoint(x: margin, y: yPosition), withAttributes: titleAttributes)
                    yPosition += 25

                    // Draw exercises
                    let exerciseAttributes: [NSAttributedString.Key: Any] = [
                        .font: UIFont.systemFont(ofSize: 12)
                    ]

                    for exercise in workout.exercisesArray {
                        let exerciseName = exercise.exercise?.name ?? "Unknown"
                        let text = "\(exerciseName): \(exercise.sets) sets × \(exercise.reps) reps @ \(exercise.weight) lbs"
                        text.draw(at: CGPoint(x: margin + 20, y: yPosition), withAttributes: exerciseAttributes)
                        yPosition += 20

                        // Check if we need a new page
                        if yPosition > pageHeight - margin - 50 {
                            context.beginPage()
                            yPosition = margin
                        }
                    }

                    yPosition += 20 // Space between workouts
                }
            }

            return fileURL
        } catch {
            print("Failed to create PDF: \(error.localizedDescription)")
            return nil
        }
    }

    /// Export body measurements to CSV
    static func exportMeasurementsToCSV(measurements: [BodyMeasurement]) -> URL? {
        var csvString = "Date,Weight,Chest,Waist,Hips,Notes\n"

        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium

        for measurement in measurements {
            let dateString = dateFormatter.string(from: measurement.date)
            let notes = measurement.notes?.replacingOccurrences(of: ",", with: ";") ?? ""

            let row = "\(dateString),\(measurement.weight),\(measurement.chest),\(measurement.waist),\(measurement.hips),\(notes)\n"
            csvString.append(row)
        }

        let fileName = "measurements_export_\(Date().timeIntervalSince1970).csv"
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileURL = tempDirectory.appendingPathComponent(fileName)

        do {
            try csvString.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Failed to export measurements CSV: \(error.localizedDescription)")
            return nil
        }
    }
}
