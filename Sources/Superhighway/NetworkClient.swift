import HTTPTypes
import Foundation

public protocol NetworkTransport: Sendable {
    func perform(request: HTTPRequest) async throws -> (Data, HTTPResponse)
}

public struct NetworkClient: Sendable {
    public let transport: NetworkTransport

    public init(
        transport: NetworkTransport
    ) {
        self.transport = transport
    }

    public func data(for request: HTTPRequest) async throws -> (Data, HTTPResponse) {
        try await transport.perform(request: request)
    }
}
