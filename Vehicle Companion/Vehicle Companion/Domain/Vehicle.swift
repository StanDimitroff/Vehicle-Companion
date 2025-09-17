//
//  Vehicle.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 15.09.25.
//

import Foundation
import SwiftData

@Model
class Vehicle {
  @Attribute(.unique) var id: UUID
  var nickName: String
  var make: String
  var model: String
  var year: UInt
  var vin: String
  var fuelType: String

  init(
    id: UUID,
    nickName: String,
    make: String,
    model: String,
    year: UInt,
    vin: String,
    fuelType: String
  ) {
    self.id = id
    self.nickName = nickName
    self.make = make
    self.model = model
    self.year = year
    self.vin = vin
    self.fuelType = fuelType
  }

  init() {
    self.id = UUID()
    self.nickName = ""
    self.make = ""
    self.model = ""
    self.year = 0
    self.vin = ""
    self.fuelType = ""
  }
}
