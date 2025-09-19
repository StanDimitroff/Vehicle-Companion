//
//  LocalPlace.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 19.09.25.
//

import Foundation
import SwiftData

@Model
class LocalPlace {
  @Attribute(.unique) var id: Int
  var name: String
  var imageURL: URL
  var browserURL: URL
  var rating: Float
  var categoryName: String
  var latitude: Double
  var longitude: Double

  init(
    id: Int,
    name: String,
    imageURL: URL,
    browserURL: URL,
    rating: Float,
    categoryName: String,
    latitude: Double,
    longitude: Double
  ) {
    self.id = id
    self.name = name
    self.imageURL = imageURL
    self.browserURL = browserURL
    self.rating = rating
    self.categoryName = categoryName
    self.latitude = latitude
    self.longitude = longitude
  }
}
