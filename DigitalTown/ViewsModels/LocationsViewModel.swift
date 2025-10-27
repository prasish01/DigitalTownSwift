//
//  LocationsViewModel.swift
//  DigitalTown
//
//  Created by Prasish  on 28/10/25.

import Foundation
import MapKit
import SwiftUI

class LocationsViewModel: ObservableObject {
    
    // All loaded locations
    @Published var locations: [Location]
    
    // Current location on map
    @Published var mapLocation: Location {
        didSet {
            updateMapRegion(location: mapLocation)
        }
    }
    
    // Current MapRegion
    @Published var mapRegion: MKCoordinateRegion = MKCoordinateRegion()
    let mapSpan = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05) // Tighter zoom
    
    // Show list of locations
    @Published var showLocationsList: Bool = false
    
    // Show location detail via sheet
    @Published var sheetLocation: Location? = nil
    
    // Filtering
    @Published var selectedFilter: LocationType? = nil
    
    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
        self.mapLocation = locations.first!
        self.updateMapRegion(location: locations.first!)
    }
    
    // Filtered locations based on selection
    var filteredLocations: [Location] {
        if let filter = selectedFilter {
            return locations.filter { $0.type == filter }
        }
        return locations
    }
    
    private func updateMapRegion(location: Location) {
        withAnimation(.easeInOut) {
            mapRegion = MKCoordinateRegion(
                center: location.coordinates,
                span: mapSpan
            )
        }
    }
    
    func toggleLocationsList() {
        withAnimation(.easeInOut) {
            showLocationsList.toggle()
        }
    }
    
    func showNextLocation(location: Location) {
        withAnimation(.easeInOut) {
            mapLocation = location
            showLocationsList = false
        }
    }
    
    func nextButtonPressed() {
        let currentLocations = selectedFilter != nil ? filteredLocations : locations
        
        guard let currentIndex = currentLocations.firstIndex(where: { $0 == mapLocation }) else {
            print("Could not find current index in locations array!")
            return
        }
        
        let nextIndex = currentIndex + 1
        if currentLocations.indices.contains(nextIndex) {
            showNextLocation(location: currentLocations[nextIndex])
        } else if let firstLocation = currentLocations.first {
            showNextLocation(location: firstLocation)
        }
    }
    
    func setFilter(_ filter: LocationType?) {
        selectedFilter = filter
        if let firstLocation = filteredLocations.first {
            showNextLocation(location: firstLocation)
        }
    }
}
