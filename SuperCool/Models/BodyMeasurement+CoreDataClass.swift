//
//  BodyMeasurement+CoreDataClass.swift
//  SuperCool - Workout Tracker
//
//  Core Data managed object for BodyMeasurement entity
//

import Foundation
import CoreData

@objc(BodyMeasurement)
public class BodyMeasurement: NSManagedObject {

    /// Create a new body measurement in the given context
    static func create(
        context: NSManagedObjectContext,
        weight: Double,
        date: Date = Date(),
        chest: Double? = nil,
        waist: Double? = nil,
        hips: Double? = nil,
        notes: String? = nil
    ) -> BodyMeasurement {
        let measurement = BodyMeasurement(context: context)
        measurement.id = UUID()
        measurement.weight = weight
        measurement.date = date
        measurement.chest = chest ?? 0
        measurement.waist = waist ?? 0
        measurement.hips = hips ?? 0
        measurement.notes = notes
        return measurement
    }
}
