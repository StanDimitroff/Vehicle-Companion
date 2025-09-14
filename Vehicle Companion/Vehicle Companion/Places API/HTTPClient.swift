//
//  HTTPClient.swift
//  Vehicle Companion
//
//  Created by Stanislav Dimitrov on 14.09.25.
//

import Foundation

public protocol HTTPClient {
  typealias Result = (data: Data, response: HTTPURLResponse)

  func perform(_ request: URLRequest) async throws -> Result
}
