//
//  PlacesList+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import Foundation

extension PlacesListView {

  @Observable
  @MainActor
  final class ViewModel {

    private let placesService: PlacesService

    private(set) var places: [PlacePresentationModel] = []

    init(placesService: PlacesService) {
      self.placesService = placesService
    }

    func loadPlaces() async {
      do {
        let places = try await placesService.loadPlaces()
        self.places = places.toPresentationModel()
      } catch {
        print("")
      }
    }
  }
}

private extension Array where Element == Place {
  func toPresentationModel() -> [PlacePresentationModel] {
    map {
      .init(
        id: $0.id,
        iconURL: $0.imageURL,
        name: $0.name,
        categoryName: $0.categoryName,
        rating: String(format: "%.1f", $0.rating)
      )
    }
  }
}

struct PlacePresentationModel: Identifiable {
  let id: Int
  let iconURL: URL
  let name: String
  let categoryName: String
  let rating: String
}
