# Superhighway

_🚧 Under Construction 🚧_

This branch represents a total rewrite of Superhighway and a shift in the underlying aims and philosophy of the library. We'll see how far I get with it but the goals are as follows:

## Goals

- Move away from extensions on URLSession towards a more generic and extensible network client type
- Break any direct dependencies on Foundation, the library should be fully cross platform
- Allow swapping out the underlying transport. URLSession and SwiftNIO backends make sense as a starting point, maybe also include a mock transport that can be easily subbed in for tests?
- Pluggable middleware - this is something swift-openapi-generator does that I really love, you can compose really complex behaviour by combining simple, testable primitives.

## Potential Ideas

- A big part of building a robust network service is validation and error handling logic, which the current design largely skims over. Would be nice to have some way to e.g. perform status code validation, support decoding multiple prospective response types (maybe branch on status code?), etc.-

## API Sketches

```swift
let transport: NetworkTransport = URLSessionTransport() // or SwiftNIOTransport()?
let middlewares: [NetworkMiddleware] = [.logging()]
let client = NetworkClient(transport: transport, middlewares: [middlewares])

let authenticatedClient = networkClient
  .addingMiddleware(.bearerAuthorization(myToken))

func getRepository(author: String, name: String) -> Endpoint<Repository> {
  return Endpoint(
    decoding: Repository.self, // maybe add a `deserializing` overload for swift-serialization?
    method: .get, 
    url: URL(string: "https://api.github.com/repos/\(author)/\(name)")!
  )
}

let (repository, httpResponse) = try await authenticatedClient.response(for: endpoint)
```
