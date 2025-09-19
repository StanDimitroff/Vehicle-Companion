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

  init() {
    URLCache.shared.memoryCapacity = 10_000_000
    URLCache.shared.diskCapacity = 1_000_000_000
  }

  var body: some Scene {
    WindowGroup {
      ContentView()
    }
    .modelContainer(for: [Vehicle.self, LocalPlace.self])
  }
}
