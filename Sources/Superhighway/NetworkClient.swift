import Foundation
import HTTPTypes

public protocol NetworkTransport: Sendable {
    func perform(request: HTTPRequest, body: Data?) async throws -> (Data, HTTPResponse)
}

public protocol NetworkMiddleware: Sendable {
    func intercept(
        request: HTTPRequest,
        body: Data?,
        next: @Sendable (HTTPRequest, Data?) async throws -> (Data, HTTPResponse)
    ) async throws -> (Data, HTTPResponse)
}

public struct NetworkClient: Sendable {
    public let transport: NetworkTransport
    public var middlewares: [NetworkMiddleware]

    public init(
        transport: NetworkTransport,
        middlewares: [NetworkMiddleware] = []
    ) {
        self.transport = transport
        self.middlewares = middlewares
    }

    public func data(for request: HTTPRequest, body: Data?) async throws -> (Data, HTTPResponse) {
        try await data(for: request, body: body, index: 0)
    }

    public func data(for request: HTTPRequest, body: Data?, index: Int) async throws -> (Data, HTTPResponse) {
        if index == middlewares.endIndex {
            try await transport.perform(request: request, body: body)
        } else {
            try await middlewares[index].intercept(request: request, body: body) { request, body in
                try await self.data(for: request, body: body, index: index + 1)
            }
        }
    }
}
