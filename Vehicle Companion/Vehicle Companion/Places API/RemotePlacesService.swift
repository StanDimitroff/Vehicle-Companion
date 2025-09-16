//
//  RemotePlacesService.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation

final class RemotePlacesService: PlacesService {

  typealias Result = PlacesService.Result

  static private var namespace: String { "pois" }

  private let baseURL: URL
  private let client: HTTPClient

  enum Error: Swift.Error, LocalizedError {
    case invalidStatusCode
    case invalidData

    public var errorDescription: String? {
      switch self {
      case .invalidStatusCode:
        return "Operation failed due to invalid status code."
      case .invalidData:
        return "Data cannot be processed."
      }
    }
  }

  init(baseURL: URL, client: HTTPClient) {
    self.baseURL = baseURL
    self.client = client
  }

  func loadPlaces() async throws -> Result {
    let queryItems: [URLQueryItem] = [
      .init(name: "sw_corner", value: "-84.540499,39.079888"),
      .init(name: "ne_corner", value: "-84.494260,39.113254"),
      .init(name: "page_size", value: "50")
    ]
    var request = URLRequest(
      url: baseURL.appendingPathComponent(
        Self.namespace,
        conformingTo: .url
      ).appendingPathComponent("discover", conformingTo: .url).appending(queryItems: queryItems)
    )
    request.httpMethod = "GET"

    let result = try await client.perform(request)
    let places = try Self.map(result.data, response: result.response)

    return places.toModels()
  }
}

private extension RemotePlacesService {
  static func map(_ data: Data, response: HTTPURLResponse) throws -> [RemotePlace] {

    guard response.statusCode == 200 else { throw Error.invalidStatusCode }
    guard let root = try? JSONDecoder().decode(Root.self, from: data) else { throw Error.invalidData }

    return root.places
  }
}

private extension Array where Element == RemotePlace {
  func toModels() -> [Place] {
    return map {
      .init(
        id: $0.id,
        name: $0.name,
        imageURL: $0.imageURL,
        browserURL: $0.browserURL,
        rating: $0.rating ?? 0.0,
        categoryName: $0.categoryName,
        location: .init(latitude: $0.location[0], longitude: $0.location[1])
      )
    }
  }
}

private struct Root: Decodable {
  let places: [RemotePlace]

  enum CodingKeys: String, CodingKey {
    case places = "pois"
  }
}

private struct RemotePlace: Decodable {
  let id: Int
  let name: String
  let imageURL: URL
  let browserURL: URL
  let categoryName: String
  let rating: Float?
  let location: [Double]

  enum CodingKeys: String, CodingKey {
    case id
    case name
    case imageURL = "v_320x320_url"
    case browserURL = "url"
    case categoryName = "primary_category_display_name"
    case rating
    case location = "loc"
  }
}
