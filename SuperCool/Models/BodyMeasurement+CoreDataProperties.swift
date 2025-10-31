//
//  BodyMeasurement+CoreDataProperties.swift
//  SuperCool - Workout Tracker
//
//  Core Data properties for BodyMeasurement entity
//

import Foundation
import CoreData

extension BodyMeasurement {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<BodyMeasurement> {
        return NSFetchRequest<BodyMeasurement>(entityName: "BodyMeasurement")
    }

    @NSManaged public var id: UUID
    @NSManaged public var date: Date
    @NSManaged public var weight: Double
    @NSManaged public var chest: Double
    @NSManaged public var waist: Double
    @NSManaged public var hips: Double
    @NSManaged public var notes: String?
}

extension BodyMeasurement: Identifiable {}
