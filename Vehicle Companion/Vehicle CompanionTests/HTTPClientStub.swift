//
//  HTTPClientStub.swift
//  Vehicle CompanionTests
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation
import Vehicle_Companion

final class HTTPClientStub: HTTPClient {
  struct Stub {
    let result: (statusCode: Int, data: Data)?
    let error: Error?
  }

  private var stub: Stub?

  private(set) var sentRequests: [URLRequest] = []

  func stub(result: (statusCode: Int, data: Data)?, error: Error?) {
    stub = Stub(result: result, error: error)
  }

  func perform(_ request: URLRequest) async throws -> HTTPClient.Result {
    sentRequests.append(request)

    if let error = stub?.error {
      throw error
    }

    if let result = stub?.result {
      let response = HTTPURLResponse(
        url: request.url!,
        statusCode: result.statusCode,
        httpVersion: nil,
        headerFields: nil)!

      return (result.data, response)
    }

    throw NSError(domain: "Empty error", code: 0)
  }
}
