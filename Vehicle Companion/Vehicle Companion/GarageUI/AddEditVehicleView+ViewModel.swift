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

    private var context: ModelContext

    private(set) var saveError: Error?

    init(context: ModelContext) {
      self.context = context
    }

    var nickName: String = ""
    var make: String = ""
    var model: String = ""
    var year: String = ""
    var vin: String = ""
    var fuelType: String = ""

    func addVehicle() {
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
      } catch {
        saveError = error
      }
    }
  }
}
