//
//  MockMiddleware.swift
//  Superhighway
//
//  Created by Rhys Powell on 18/12/2026.
//

import Foundation
import HTTPTypes
import Superhighway

final class MockMiddleware: NetworkMiddleware {
    let interceptRequest:
        @Sendable (
            HTTPRequest,
            Data?,
            @Sendable (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)
        ) async throws -> (Data, HTTPResponse)

    init(
        _ interceptRequest:
            @Sendable @escaping (
                HTTPRequest,
                Data?,
                @Sendable (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)
            ) async throws -> (Data, HTTPResponse)
    ) {
        self.interceptRequest = interceptRequest
    }

    func intercept(
        request: HTTPRequest,
        body: Data?,
        next: @Sendable (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)
    ) async throws -> (Data, HTTPResponse) {
        try await interceptRequest(request, body, next)
    }
}
