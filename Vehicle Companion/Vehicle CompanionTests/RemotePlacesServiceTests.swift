//
//  RemotePlacesServiceTests.swift
//  Vehicle CompanionTests
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import XCTest
@testable import Vehicle_Companion

final class RemotePlacesServiceTests: XCTestCase {

  func test_init_doesNotRequestDataFromURL() {
    let url = URL(string: "https://test.com")!
    let (_, client) = makeSUT(url: url)

    XCTAssertTrue(client.sentRequests.isEmpty)
  }

  func test_loadPlaces_performsURLRequest() async  {
    let (sut, client) = makeSUT()

    do {
      _ = try await sut.loadPlaces()
    } catch {

    }

    XCTAssertEqual(client.sentRequests.count, 1)
  }

  // MARK: - Sad path

  func test_loadPlaces_deliversErrorOnHTTPClientError() async throws {
    let (sut, client) = makeSUT()

    client.stub(result: nil, error: NSError(domain: "HTTPClient", code: 0))

    do {
      _ = try await sut.loadPlaces()
      XCTFail("Expected error, got no error")
    } catch {

    }
  }

  func test_loadPlaces_deliversInvalidDataErrorOnNon200HTTPResponse() {
    let (sut, client) = makeSUT()

    let samples = statusCodeSamples()
    samples.enumerated().forEach { _, code in
      client.stub(result: (statusCode: code, data: Data()), error: nil)
      Task { [weak sut] in
        guard let sut else { return }
        do {
          _ = try await sut.loadPlaces()
        } catch {
          XCTAssertEqual(error as? RemotePlacesService.Error, .invalidStatusCode)
        }
      }
    }
  }

  func test_loadPlaces_deliversInvaliddataErrorOn200HTTPResponseWithInvalidJSON() async {
    let (sut, client) = makeSUT()
    let invalidJSON = Data("invalid JSON".utf8)

    client.stub(result: (statusCode: 200, data: invalidJSON), error: nil)

    do {
      _ = try await sut.loadPlaces()
    } catch {
      XCTAssertEqual(error as? RemotePlacesService.Error, .invalidData)
    }
  }

  func test_load_deliversPlacesOn200HTTPResponseWithJSONPlacesList() async throws {
    let (sut, client) = makeSUT()

    let place1 = makePlace(
      name: "Test name1",
      imageURL: URL(string: "http://url1.com")!,
      browserURL: URL(string: "http://browserurl1.com")!,
      rating: 4.5,
      location: .init(latitude: -84.537554, longitude: 39.109992)
    )

    let place2 = makePlace(
      name: "Test name2",
      imageURL: URL(string: "http://url2.com")!,
      browserURL: URL(string: "http://browserurl2.com")!,
      rating: 2.8,
      location: .init(latitude: -84.51238125726067, longitude: 39.10152002859911)
    )

    let places = [place1.model, place2.model]

    let json = makePlacesJSON([place1.json, place2.json])

    client.stub(result: (statusCode: 200, data: json), error: nil)

    let result = try await sut.loadPlaces()

    XCTAssertEqual(result, places)
  }

  // MARK: - Helpers

  private func makeSUT(
    url: URL = URL(string: "https://test.com")!,
    file: StaticString = #filePath,
    line: UInt = #line
  ) -> (sut: RemotePlacesService, client: HTTPClientStub) {
    let client = HTTPClientStub()
    let sut = RemotePlacesService(baseURL: url, client: client)

    return (sut: sut, client: client)
  }

  private func statusCodeSamples() -> [Int] {
    [199, 201, 300, 399, 500]
  }

  private func makePlace(
    name: String,
    imageURL: URL,
    browserURL: URL,
    rating: Float,
    location: Place.Location
  ) -> (model: Place, json: [String: Any]) {
    let place = Place(
      id: UUID().hashValue,
      name: name,
      imageURL: imageURL,
      browserURL: browserURL,
      rating: rating,
      categoryName: "Outdoors & Recreation",
      location: location
    )

    let json: [String: Any] = [
      "id": place.id,
      "name": place.name,
      "loc": [place.location.latitude, place.location.longitude],
      "v_320x320_url": place.imageURL.absoluteString,
      "primary_category_display_name": place.categoryName,
      "rating": place.rating,
      "url": place.browserURL.absoluteString
    ]

    return (place, json.compactMapValues { $0 })
  }

  private func makePlacesJSON(_ places: [[String: Any]]) -> Data {
    let json = ["pois": places]
    return  try! JSONSerialization.data(withJSONObject: json)
  }
}
