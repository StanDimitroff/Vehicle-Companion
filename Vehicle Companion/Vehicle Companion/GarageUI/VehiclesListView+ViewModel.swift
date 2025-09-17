//
//  VehiclesListView+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import Foundation
import SwiftUICore
import SwiftData

extension VehiclesListView {

  @Observable
  @MainActor
  final class ViewModel {

    private var context: ModelContext
    private(set) var vehicles: [VehicleListPresentationModel] = []

    private(set) var loadError: Error?

    init(context: ModelContext) {
      self.context = context
    }

    func loadVehicles() {
      do {
        let descriptor = FetchDescriptor<Vehicle>()
        let storedVehicles = try context.fetch(descriptor)
        self.vehicles = storedVehicles.toPresentationModels()
      } catch {
        loadError = error
      }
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
