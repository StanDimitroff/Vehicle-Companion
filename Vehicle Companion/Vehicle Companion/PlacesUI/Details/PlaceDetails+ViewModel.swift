//
//  PlaceDetails+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 16.09.25.
//

import Foundation
import SwiftData

extension PlaceDetailsView {

  @Observable
  final class ViewModel {

    @ObservationIgnored
    private let place: Place

    @ObservationIgnored
    private var context: ModelContext

    @ObservationIgnored
    private var localPlace: LocalPlace? {
      didSet {
        placeDetails = place.toPresentationModel(isFavourite: localPlace != nil)
      }
    }

    private(set) var placeDetails: PlaceDetailsPresentationModel?

    private(set) var error: Error?

    init(place: Place, context: ModelContext) {
      self.place = place
      self.context = context
    }

    func toggleFavouritePlace() {
      if let localPlace {
        context.delete(localPlace)
        saveContext()
        self.localPlace = nil
      } else {
        let localPlace = place.toLocalPlace()
        context.insert(localPlace)
        saveContext()
        self.localPlace = localPlace
      }
    }

    func loadSavedPlace() {
      let placeId = self.place.id
      var descriptor = FetchDescriptor<LocalPlace>(
        predicate: #Predicate { $0.id == placeId }
      )
      descriptor.fetchLimit = 1

      do {
        self.localPlace = try context.fetch(descriptor).first
      } catch {
        self.error = error
      }
    }

    private func saveContext() {
      do {
        try context.save()
      } catch {
        self.error = error
      }
    }
  }
}

private extension Place {
  func toPresentationModel(isFavourite: Bool) -> PlaceDetailsPresentationModel {
    PlaceDetailsPresentationModel(
      name: name,
      categoryName: categoryName,
      rating: String(format: "%.1f", rating),
      browserURL: browserURL,
      isFavorite: isFavourite
    )
  }
}

private extension Place {
  func toLocalPlace() -> LocalPlace {
    LocalPlace(
      id: id,
      name: name,
      imageURL: imageURL,
      browserURL: browserURL,
      rating: rating,
      categoryName: categoryName,
      latitude: location.latitude,
      longitude: location.longitude
    )
  }
}

struct PlaceDetailsPresentationModel {
  let name: String
  let categoryName: String
  let rating: String
  let browserURL: URL
  let isFavorite: Bool
}
