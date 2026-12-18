import Foundation
import HTTPTypes
import Superhighway
import Testing



@Suite struct `Network Client` {
    @Test func `passes a request to its transport and returns the response`() async throws {
        let expectedRequestBody = UUID().uuidString.data(using: .utf8)!
        let expectedData = UUID().uuidString.data(using: .utf8)!
        let expectedResponse = HTTPResponse(status: .ok)

        try await confirmation("Transport should be called exactly once", expectedCount: 1) { confirm in
            let transport = MockTransport { request, body in
                #expect(body == expectedRequestBody)
                confirm()
                return (expectedData, expectedResponse)
            }

            let client = NetworkClient(transport: transport)

            let (data, response) = try await client.data(
                for: HTTPRequest(url: URL(string: "https://example.com")!),
                body: expectedRequestBody
            )

            #expect(data == expectedData)
            #expect(response == expectedResponse)
        }
    }

    @Test func `passes requests through its middleware chain`() async throws {
        let middlewareA = MockMiddleware { request, body, next in
            let updatedBody = String(data: body!, encoding: .utf8)!
                .appending("A->")
                .data(using: .utf8)!
            let (data, response) = try await next(request, updatedBody)
            let updatedResponseBody = String(data: data, encoding: .utf8)!
                .appending("A<-")
                .data(using: .utf8)!
            return (updatedResponseBody, response)
        }
        let middlewareB = MockMiddleware { request, body, next in
            let updatedBody = String(data: body!, encoding: .utf8)!
                .appending("B->")
                .data(using: .utf8)!
            let (data, response) = try await next(request, updatedBody)
            let updatedResponseBody = String(data: data, encoding: .utf8)!
                .appending("B<-")
                .data(using: .utf8)!
            return (updatedResponseBody, response)
        }
        let echoTransport = MockTransport { _, requestBody in
            (requestBody ?? Data() , HTTPResponse(status: .ok))
        }

        let client = NetworkClient(
            transport: echoTransport,
            middlewares: [middlewareA, middlewareB]
        )

        let (data, response) = try await client.data(
            for: HTTPRequest(url: URL(string: "https://example.com")!),
            body: "".data(using: .utf8)
        )

        #expect(String(data: data, encoding: .utf8) == "A->B->B<-A<-")
        #expect(response.status == .ok)
    }
}
