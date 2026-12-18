//
//  MockTransport.swift
//  Superhighway
//
//  Created by Rhys Powell on 18/12/2026.
//

import Foundation
import HTTPTypes
import Superhighway

final class MockTransport: NetworkTransport {
    struct UnimplementedError: Error {}

    let performRequest: @Sendable (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)

    init(performRequest: @Sendable @escaping (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)) {
        self.performRequest = performRequest
    }

    func perform(request: HTTPRequest, body: Data?) async throws -> (Data, HTTPResponse) {
        try await performRequest(request, body)
    }
}
