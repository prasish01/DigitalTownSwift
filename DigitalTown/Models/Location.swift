//
//  Location.swift
//  DigitalTown
//
//  Created by Prasish  on 28/10/25.


import Foundation
import MapKit

struct Location: Identifiable, Equatable {
    let name: String
    let cityName: String
    let coordinates: CLLocationCoordinate2D
    let description: String
    let imageNames: [String]
    let link: String
    let type: LocationType
    let transportData: TransportData?
    
    var id: String {
        name + cityName + type.rawValue
    }
    
    static func == (lhs: Location, rhs: Location) -> Bool {
        lhs.id == rhs.id
    }
}

// Add these new types
enum LocationType: String, CaseIterable {
    case landmark = "Landmark"
    case busStop = "Bus Stop"
    case ferryTerminal = "Ferry Terminal"
    case trainStation = "Train Station"
}

struct TransportData {
    let routeNumber: String?
    let destination: String?
    let nextArrival: String?
    let waitTime: Int?  
    let serviceStatus: ServiceStatus
}

enum ServiceStatus: String {
    case onTime = "On Time"
    case delayed = "Delayed"
    case cancelled = "Cancelled"
    case scheduled = "Scheduled"
}
