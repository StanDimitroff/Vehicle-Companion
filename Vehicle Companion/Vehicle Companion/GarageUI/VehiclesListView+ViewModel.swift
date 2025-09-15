//
//  VehiclesListView+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import Foundation
import SwiftUICore

extension VehiclesListView {

  @Observable
  @MainActor
  final class ViewModel {

    private(set) var vehicles: [VehicleListPresentationModel] = []

    func loadVehicles() {
      let storedVehicles: [Vehicle] = []

      self.vehicles = storedVehicles.toPresentationModels()
    }
  }
}

private extension Array where Element == Vehicle {
  func toPresentationModels() -> [VehicleListPresentationModel] {
    map {
      .init(
        id: $0.id,
        photo: Image(systemName: ""),
        nickName: $0.nickName,
        make: $0.make,
        model: $0.model,
        year: String($0.year)
      )
    }
  }
}

struct VehicleListPresentationModel: Identifiable {
  let id: UUID
  let photo: Image
  let nickName: String
  let make: String
  let model: String
  let year: String
}
