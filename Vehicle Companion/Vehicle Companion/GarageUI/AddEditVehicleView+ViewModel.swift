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
    private var vehicle: Vehicle {
      didSet {
        nickName = vehicle.nickName
        make = vehicle.make
        model = vehicle.model
        year = String(vehicle.year)
        vin = vehicle.vin
        fuelType = vehicle.fuelType
      }
    }

    private let vehicleDidSave: () -> Void

    private(set) var saveError: Error?

    init(context: ModelContext, vehicle: Vehicle, vehicleDidSave: @escaping () -> Void) {
      self.context = context
      self.vehicle = vehicle
      self.vehicleDidSave = vehicleDidSave
    }

    var nickName: String = ""
    var make: String = ""
    var model: String = ""
    var year: String = ""
    var vin: String = ""
    var fuelType: String = ""

    func addVehicle() {
      let isValid = !nickName.isEmpty &&
      !make.isEmpty && !model.isEmpty &&
      !year.isEmpty && !vin.isEmpty &&
      !fuelType.isEmpty && UInt(year) != nil
      guard isValid else { return }

      let vehicle = Vehicle(
        id: UUID(),
        nickName: nickName,
        make: make,
        model: model,
        year: UInt(year) ?? 0,
        vin: vin,
        fuelType: fuelType
      )

      context.insert(vehicle)
      saveContext()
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
