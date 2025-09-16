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

    enum ViewState {
      case initial
      case loading
      case loaded(isEmpty: Bool)
      case error(Error)
    }

    private let placesService: PlacesService

    private(set) var places: [PlacePresentationModel] = []
    private(set) var viewState: ViewState = .initial

    init(placesService: PlacesService) {
      self.placesService = placesService
    }

    func loadPlaces() async {
      viewState = .loading
      do {
        let places = try await placesService.loadPlaces()
        self.places = places.toPresentationModel()
        viewState = .loaded(isEmpty: places.isEmpty)
      } catch {
        viewState = .error(error)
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
