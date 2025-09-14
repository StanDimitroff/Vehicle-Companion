//
//  Place.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation

struct Place {
  let id: Int
  let name: String
  let imageURL: URL
  let rating: Float
  let location: Location
}

extension Place {
  struct Location {
    let latitude: Double
    let longitude: Double
  }
}
