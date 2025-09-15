//
//  PlacesListView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import SwiftUI

struct PlacesListView: View {

  private let viewModel: PlacesListView.ViewModel

  init(viewModel: PlacesListView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    List(viewModel.places, id: \.id) { place in
      PlaceListRow(
        iconURL: place.iconURL,
        name: place.name,
        categoryName: place.categoryName,
        rating: place.rating
      )
    }
    .listStyle(.plain)
    .task {
      await viewModel.loadPlaces()
    }
  }
}

private struct PlaceListRow: View {
  let iconURL: URL
  let name: String
  let categoryName: String
  let rating: String

  var body: some View {
    HStack {
      AsyncImage(url: iconURL)
        .frame(width: 70, height: 70)
        .clipShape(Circle())

      VStack(alignment: .leading) {
        Text(name)
          .font(.headline)
        Text(categoryName)
          .font(.subheadline)
        Text(rating)
          .font(.subheadline)
      }
    }
  }
}

  //#Preview {
  //  PlacesListView()
  //}
