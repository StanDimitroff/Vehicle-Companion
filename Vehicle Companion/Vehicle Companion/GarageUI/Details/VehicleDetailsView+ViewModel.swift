//
//  VehicleDetailsView+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 17.09.25.
//

import Foundation

extension VehicleDetailsView {

  @Observable
  final class ViewModel {

    private let vehicle: Vehicle

    private(set) var vehicleDetails: VehicleDetailsPresentationModel?

    init(vehicle: Vehicle) {
      self.vehicle = vehicle
      vehicleDetails = vehicle.toPresentationModel()
    }
  }
}

private extension Vehicle {
  func toPresentationModel() -> VehicleDetailsPresentationModel {
    VehicleDetailsPresentationModel(
      nickName: nickName,
      make: make,
      model: model,
      year: String(year),
      fuelType: fuelType
    )
  }
}

struct VehicleDetailsPresentationModel {
  let nickName: String
  let make: String
  let model: String
  let year: String
  let fuelType: String
}
