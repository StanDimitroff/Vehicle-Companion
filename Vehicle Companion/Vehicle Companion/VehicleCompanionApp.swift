//
//  VehicleCompanionApp.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import SwiftUI

@main
struct VehicleCompanionApp: App {

  private let placesService: PlacesService = RemotePlacesService(
    baseURL: URL(string: "https://api2.roadtrippers.com/api/v2")!,
    client: AlamofireHTTPClient()
  )

  var body: some Scene {
    WindowGroup {
      PlacesListView(viewModel: .init(placesService: placesService))
    }
  }
}
