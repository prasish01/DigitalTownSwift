//
//  LocationMapAnnotationView.swift
//  DigitalTown
//
//  Created by Prasish  on 08/10/25.
//

import SwiftUI
import MapKit



import SwiftUI

struct LocationMapAnnotationView: View {
    
    let location: Location
    let accentColor = Color("AccentColor")
    
    var body: some View {
        VStack(spacing: 0) {
            // Dynamic icon based on location type
            Image(systemName: getIconName(for: location.type))
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 20)
                .font(.headline)
                .foregroundColor(.white)
                .padding(8)
                .background(getColor(for: location.type))
                .cornerRadius(20)
            
            Image(systemName: "triangle.fill")
                .resizable()
                .scaledToFit()
                .foregroundColor(getColor(for: location.type))
                .frame(width: 8, height: 8)
                .rotationEffect(Angle(degrees: 180))
                .offset(y: -2)
                .padding(.bottom, 30)
        }
    }
    
    private func getIconName(for type: LocationType) -> String {
        switch type {
        case .busStop: return "bus"
        case .ferryTerminal: return "ferry"
        case .trainStation: return "tram"
        case .landmark: return "building.columns"
      
        }
    }
    
    private func getColor(for type: LocationType) -> Color {
        switch type {
        case .busStop: return .blue
        case .ferryTerminal: return .green
        case .trainStation: return .purple
        case .landmark: return .red
       
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        LocationMapAnnotationView(location: Location(
            name: "Test",
            cityName: "Auckland",
            coordinates: CLLocationCoordinate2D(latitude: -36.8485, longitude: 174.7633),
            description: "Test",
            imageNames: [],
            link: "",
            type: .busStop,
            transportData: nil
        ))
    }
}
