//
//  PlaceDetailsView.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 16.09.25.
//

import SwiftUI

struct PlaceDetailsView: View {

  private let viewModel: PlaceDetailsView.ViewModel

  init(viewModel: PlaceDetailsView.ViewModel) {
    self.viewModel = viewModel
  }

  var body: some View {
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
    }
  }
}

//#Preview {
//  PlaceDetailsView()
//}
