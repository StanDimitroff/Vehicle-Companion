//
//  PlacesTabView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 18.09.25.
//

import SwiftUI

struct PlacesTabView: View {

  private let placesService: PlacesService = RemotePlacesService(
    baseURL: URL(string: "https://api2.roadtrippers.com/api/v2")!,
    client: AlamofireHTTPClient()
  )

  @Environment(\.modelContext) private var context

  var body: some View {
    NavigationStack {
      PlacesListView(viewModel: .init(placesService: placesService))
        .navigationTitle("Places")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .navigationDestination(for: Place.self) { place in
          PlaceDetailsView(viewModel: .init(place: place, context: context))
        }
    }
  }
}
