//
//  LocationDetailView.swift
//  DigitalTown
//
//  Created by Prasish  on 06/10/25.
//


import SwiftUI
import MapKit

struct LocationDetailView: View {
    
    @EnvironmentObject private var vm: LocationsViewModel
    let location: Location
    
    var body: some View {
        ScrollView {
            VStack {
                imageSection
                    .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
                
                VStack(alignment: .leading, spacing: 16) {
                    titleSection
                    Divider()
                    
                    // TRANSPORT DATA CARD (New Section)
                    if let transportData = location.transportData {
                        transportCardSection(transportData: transportData)
                        Divider()
                    }
                    
                    descriptionSection
                    
                    if location.type == .landmark {
                        Divider()
                        mapLayer
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
        }
        .ignoresSafeArea()
        .background(.ultraThinMaterial)
        .overlay(backButton, alignment: .topLeading)
    }
}


extension LocationDetailView {
    
    private func transportCardSection(transportData: TransportData) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Live Transport Info")
                .font(.headline)
                .foregroundColor(.primary)
            
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    if let route = transportData.routeNumber {
                        HStack {
                            Image(systemName: getTransportIcon(for: location.type))
                            Text("Route \(route)")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                        }
                    }
                    
                    if let destination = transportData.destination {
                        Text("To: \(destination)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 8) {
                    if let arrival = transportData.nextArrival {
                        Text("Next: \(arrival)")
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    
                    if let waitTime = transportData.waitTime {
                        HStack {
                            Image(systemName: "clock")
                            Text("\(waitTime) min")
                                .font(.caption)
                                .foregroundColor(waitTimeColor(waitTime))
                        }
                    }
                    
                    // Service status badge
                    Text(transportData.serviceStatus.rawValue)
                        .font(.system(size: 10, weight: .bold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(statusColor(transportData.serviceStatus))
                        .foregroundColor(.white)
                        .cornerRadius(6)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 5)
    }
    
    private func getTransportIcon(for type: LocationType) -> String {
        switch type {
        case .busStop: return "bus"
        case .ferryTerminal: return "ferry"
        case .trainStation: return "tram"
        default: return "location"
        }
    }
    
    private func waitTimeColor(_ minutes: Int) -> Color {
        switch minutes {
        case 0...5: return .green
        case 6...15: return .orange
        default: return .red
        }
    }
    
    private func statusColor(_ status: ServiceStatus) -> Color {
        switch status {
        case .onTime: return .green
        case .delayed: return .orange
        case .cancelled: return .red
        case .scheduled: return .blue
        }
    }
}

extension LocationDetailView {

    private var imageSection: some View {
        TabView {
            ForEach(location.imageNames, id: \.self) { imageName in
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width)
                    .clipped()
            }
        }
        .frame(height: 500)
        .tabViewStyle(PageTabViewStyle())
    }

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 8){
            Text(location.name)
                .font(.largeTitle)
                .fontWeight(.semibold)

            Text(location.cityName)
                .font(.title3)
                .foregroundColor(.secondary)
        }
    }
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 16){
            Text(location.description)
                .font(.subheadline)
                .foregroundColor(.secondary)

            if let url = URL(string: location.link) {
                Link("Read more on Wikipedia", destination: url)
                    .font(.headline)
                    .tint(.blue)
            }
        }
    }

    private var mapLayer: some View {
        Map(coordinateRegion: .constant(MKCoordinateRegion(
            center: location.coordinates,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))),
            annotationItems: [location]) { location in
            MapAnnotation(coordinate: location.coordinates) {
                LocationMapAnnotationView(location: location)
                    .shadow(radius: 10)
            }
        }
        .allowsHitTesting(false)
        .aspectRatio(1, contentMode: .fit)
        .cornerRadius(30)
    }

    private var backButton: some View {
        Button {
            vm.sheetLocation = nil
        } label: {
            Image(systemName: "xmark")
                .font(.headline)
                .padding(16)
                .foregroundColor(.primary)
                .background(.thickMaterial)
                .cornerRadius(10)
                .shadow(radius: 4)
                .padding()
        }
    }
}

#Preview {
    LocationDetailView(location: LocationsDataService.locations.first!)
        .environmentObject(LocationsViewModel())
}
