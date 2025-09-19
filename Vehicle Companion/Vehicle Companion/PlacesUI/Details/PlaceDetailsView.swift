//
//  PlaceDetailsView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 16.09.25.
//

import SwiftUI

struct PlaceDetailsView: View {

  private let viewModel: ViewModel

  init(viewModel: ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
    ZStack {
      if let details = viewModel.placeDetails {
        VStack {
          Text(details.name)
            .font(.headline)
          Text(details.categoryName)
            .font(.subheadline)
          Text(details.rating)
            .font(.subheadline)

          Spacer()

          Link("Open in Browser", destination: details.browserURL)
            .font(.body)
            .foregroundColor(.blue)
            .padding(.bottom)
        }
        .toolbar {
          Button(action: viewModel.toggleFavouritePlace) {
            Image(systemName: details.isFavorite ? "heart.fill" : "heart")
          }
        }
      }
    }
    .onAppear(perform: viewModel.loadSavedPlace)
  }
}
