//
//  VehicleCompanionApp.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import SwiftUI
import SwiftData

@main
struct VehicleCompanionApp: App {
  var body: some Scene {
    WindowGroup {
      ContentView()
    }
    .modelContainer(for: Vehicle.self)
  }
}
