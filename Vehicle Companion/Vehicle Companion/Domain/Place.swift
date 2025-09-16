//
//  Place.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation

struct Place: Equatable, Hashable {
  let id: Int
  let name: String
  let imageURL: URL
  let browserURL: URL
  let rating: Float
  let categoryName: String
  let location: Location
}

extension Place {
  struct Location: Equatable, Hashable {
    let latitude: Double
    let longitude: Double
  }
}
