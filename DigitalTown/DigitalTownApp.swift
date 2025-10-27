//
//  DigitalTownApp.swift
//  DigitalTown
//
//  Created by Prasish  on 08/10/25.
//

import SwiftUI


@main
struct DigitalTownApp: App {
    
    @StateObject private var vm = LocationsViewModel()
    var body: some Scene {
        WindowGroup {
            LocationsView()
                .environmentObject(vm)
        }
    }
}


