//
//  PlacesService.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation

protocol PlacesService {
  typealias Result = [Place]

  func loadPlaces() async throws -> Result
}
