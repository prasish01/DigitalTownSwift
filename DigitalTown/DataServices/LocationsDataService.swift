//
//  LocationsDataService.swift
//  MapTest
//
//  Created by Prasish  on 28/10/25.

import Foundation
import MapKit

class LocationsDataService {
    
    static let locations: [Location] = [
        
        Location(
            name: "Sky Tower",
            cityName: "Auckland",
            coordinates: CLLocationCoordinate2D(latitude: -36.8485, longitude: 174.7633),
            description: "The Sky Tower is a telecommunications and observation tower in Auckland. At 328 metres, it is the tallest freestanding structure in the Southern Hemisphere.",
            imageNames: ["skytower-1", "skytower-2", "skytower-3"],
            link: "https://en.wikipedia.org/wiki/Sky_Tower_(Auckland)",
            type: .landmark,
            transportData: nil
        ),
        
        
        Location(
            name: "Britomart Bus Terminal",
            cityName: "Auckland CBD",
            coordinates: CLLocationCoordinate2D(latitude: -36.8439, longitude: 174.7669),
            description: "Main bus terminal in Auckland CBD",
            imageNames: ["britomart-bus"],
            link: "",
            type: .busStop,
            transportData: TransportData(
                routeNumber: "NX1",
                destination: "Albany Station",
                nextArrival: "12:15 PM",
                waitTime: 8,
                serviceStatus: .onTime
            )
        ),
        
        Location(
            name: "Symonds Street Bus Stop",
            cityName: "Auckland CBD",
            coordinates: CLLocationCoordinate2D(latitude: -36.8528, longitude: 174.7642),
            description: "Bus stop near AUT University",
            imageNames: ["bus-stop-generic"],
            link: "",
            type: .busStop,
            transportData: TransportData(
                routeNumber: "25",
                destination: "Onehunga",
                nextArrival: "12:22 PM",
                waitTime: 15,
                serviceStatus: .delayed
            )
        ),
        
        // Ferry Terminals
        Location(
            name: "Auckland Ferry Terminal",
            cityName: "Auckland CBD",
            coordinates: CLLocationCoordinate2D(latitude: -36.8422, longitude: 174.7661),
            description: "Main ferry terminal serving Waiheke and Devonport",
            imageNames: ["ferry-terminal"],
            link: "",
            type: .ferryTerminal,
            transportData: TransportData(
                routeNumber: "WAI",
                destination: "Waiheke Island",
                nextArrival: "1:30 PM",
                waitTime: 45,
                serviceStatus: .scheduled
            )
        ),
        
        Location(
            name: "Devonport Ferry Terminal",
            cityName: "Devonport",
            coordinates: CLLocationCoordinate2D(latitude: -36.8314, longitude: 174.7958),
            description: "Ferry terminal serving Devonport to Auckland CBD",
            imageNames: ["devonport-ferry"],
            link: "",
            type: .ferryTerminal,
            transportData: TransportData(
                routeNumber: "DEV",
                destination: "Auckland CBD",
                nextArrival: "12:45 PM",
                waitTime: 20,
                serviceStatus: .onTime
            )
        ),
        
        
        Location(
            name: "Britomart Train Station",
            cityName: "Auckland CBD",
            coordinates: CLLocationCoordinate2D(latitude: -36.8439, longitude: 174.7672),
            description: "Main railway station in Auckland CBD",
            imageNames: ["britomart-bus"],
            link: "",
            type: .trainStation,
            transportData: TransportData(
                routeNumber: "Southern Line",
                destination: "Papakura",
                nextArrival: "12:35 PM",
                waitTime: 12,
                serviceStatus: .onTime
            )
        ),
        
        
        Location(
            name: "Viaduct Harbour",
            cityName: "Auckland",
            coordinates: CLLocationCoordinate2D(latitude: -36.8422, longitude: 174.7653),
            description: "Viaduct Harbour is a commercial and residential marina in Auckland.",
            imageNames: ["viaduct-1", "viaduct-2"],
            link: "https://en.wikipedia.org/wiki/Viaduct_Harbour",
            type: .landmark,
            transportData: nil
        ),
        
       
    ]
    
    // Helper method to filter by type
    static func locations(ofType type: LocationType) -> [Location] {
        return locations.filter { $0.type == type }
    }
}
