import Foundation
import HTTPTypes
import Superhighway
import Testing

@Suite struct `Network Client` {
    @Test func `passes a request to its transport and returns the response`() async throws {
        let expectedData = UUID().uuidString.data(using: .utf8)!
        let expectedResponse = HTTPResponse(status: .ok)

        try await confirmation("Transport should be called exactly once", expectedCount: 1) { confirm in
            let transport = MockTransport { _ in
                confirm()
                return (expectedData, expectedResponse)
            }

            let client = NetworkClient(transport: transport)

            let (data, response) = try await client.data(for: HTTPRequest(url: URL(string: "https://example.com")!))

            #expect(data == expectedData)
            #expect(response == expectedResponse)
        }
    }
}
