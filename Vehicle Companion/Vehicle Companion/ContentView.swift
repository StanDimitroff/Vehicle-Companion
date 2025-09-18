//
//  ContentView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import SwiftUI

struct ContentView: View {

  private let placesService: PlacesService = RemotePlacesService(
    baseURL: URL(string: "https://api2.roadtrippers.com/api/v2")!,
    client: AlamofireHTTPClient()
  )

  var body: some View {
    TabView {
      GarageTabView()
        .tabItem {
          Label("Garage", systemImage: "house")
        }

      PlacesListView(viewModel: .init(placesService: placesService))
        .tabItem {
          Label("Places", systemImage: "location")
        }
    }
  }
}
