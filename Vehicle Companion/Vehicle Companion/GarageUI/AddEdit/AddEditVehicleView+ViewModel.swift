//
//  AddEditVehicleView+ViewModel.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import Foundation
import SwiftData

extension AddEditVehicleView {

  @Observable
  final class ViewModel {

    @ObservationIgnored
    private var context: ModelContext

    @ObservationIgnored
    private var vehicle: Vehicle?

    private let vehicleDidSave: () -> Void

    private(set) var saveError: Error?

    init(context: ModelContext, vehicle: Vehicle? = nil, vehicleDidSave: @escaping () -> Void) {
      self.context = context
      self.vehicle = vehicle
      self.vehicleDidSave = vehicleDidSave

      nickName = vehicle?.nickName ?? ""
      make = vehicle?.make ?? ""
      model = vehicle?.model ?? ""
      year = vehicle?.year != nil ? String(vehicle?.year ?? 0) : ""
      vin = vehicle?.vin ?? ""
      fuelType = vehicle?.fuelType ?? ""
    }

    var nickName: String = ""
    var make: String = ""
    var model: String = ""
    var year: String = ""
    var vin: String = ""
    var fuelType: String = ""

    func saveVehicle() {
      let isValid = !nickName.isEmpty &&
      !make.isEmpty && !model.isEmpty &&
      !year.isEmpty && !vin.isEmpty &&
      !fuelType.isEmpty && UInt(year) != nil
      guard isValid else { return }

      if let vehicle {
        vehicle.nickName = nickName
        vehicle.make = make
        vehicle.model = model
        vehicle.year = UInt(year) ?? 0
        vehicle.vin = vin
        vehicle.fuelType = fuelType

        saveContext()
      } else {
        let newVehicle = Vehicle(
          id: UUID(),
          nickName: nickName,
          make: make,
          model: model,
          year: UInt(year) ?? 0,
          vin: vin,
          fuelType: fuelType
        )

        context.insert(newVehicle)
        saveContext()
      }
    }

    private func saveContext() {
      do {
        try context.save()
        vehicleDidSave()
      } catch {
        saveError = error
      }
    }
  }
}
