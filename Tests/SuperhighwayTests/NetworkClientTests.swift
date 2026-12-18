import Foundation
import HTTPTypes
import Superhighway
import Testing
import Synchronization

@Suite struct `Network Client` {
    @Test func `passes a request to its transport and returns the response`() async throws {
        let didCallTransport = Mutex(false)

        let uuid = UUID().uuidString

        let transport = MockTransport { _ in
            didCallTransport.withLock { $0 = true }
            return (uuid.data(using: .utf8)!, HTTPResponse(status: .ok))
        }

        let client = NetworkClient(transport: transport)

        let (data, response) = try await client.data(for: HTTPRequest(url: URL(string: "https://example.com")!))

        didCallTransport.withLock { #expect($0) }
        #expect(response.status == .ok)
        #expect(String(data: data, encoding: .utf8) == uuid)
    }
}

struct MockTransport: NetworkTransport {
    struct UnimplementedError: Error {}

    var performRequest: @Sendable (HTTPRequest) async throws -> (Data, HTTPResponse)

    func perform(request: HTTPRequest) async throws -> (Data, HTTPResponse) {
        try await performRequest(request)
    }
}
