//
//  PlaceDetails+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 16.09.25.
//

import Foundation

extension PlaceDetailsView {

  @Observable
  final class ViewModel {

    private let place: Place

    private(set) var placeDetails: PlaceDetailsPresentationModel?

    init(place: Place) {
      self.place = place
      placeDetails = place.toPresentationModel()
    }
  }
}

private extension Place {
  func toPresentationModel() -> PlaceDetailsPresentationModel {
    PlaceDetailsPresentationModel(
      name: name,
      categoryName: categoryName,
      rating: String(format: "%.1f", rating),
      browserURL: browserURL
    )
  }
}

struct PlaceDetailsPresentationModel {
  let name: String
  let categoryName: String
  let rating: String
  let browserURL: URL
}
