//
//  AlamofireHTTPClient.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation
import Alamofire

final class AlamofireHTTPClient: HTTPClient {

  private struct UnexpectedValuesRepresentation: Error { }

  func perform(_ request: URLRequest) async throws -> HTTPClient.Result {
    return try await withCheckedThrowingContinuation { continuation in
      AF.request(request)
        .response { response in
          switch response.result {
          case let .success(data):
            if let data = data, let htttpResponse = response.response {
              continuation.resume(returning: (data, htttpResponse))
            } else {
              continuation.resume(throwing: UnexpectedValuesRepresentation())
            }
          case let .failure(error):
            continuation.resume(throwing: error)
          }
        }
    }
  }
}
