import Foundation

func day27AuthorizedRequest(
    url: URL,
    token: String
) throws -> URLRequest {

    guard url.scheme == "https",
          !token.isEmpty
    else {
        throw URLError(.badURL)
    }

    var request = URLRequest(url: url)

    request.setValue(
        "Bearer \(token)",
        forHTTPHeaderField: "Authorization"
    )

    return request
}