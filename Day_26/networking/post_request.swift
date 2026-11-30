import Foundation

struct Day26NewPost: Encodable {
    let title: String
    let body: String
    let userId: Int
}

struct Day26CreatedPost: Decodable {
    let id: Int
}

func createPost() async throws -> Int {

    let url = URL(
        string: "https://jsonplaceholder.typicode.com/posts"
    )!

    var request = URLRequest(url: url)

    request.httpMethod = "POST"

    request.setValue(
        "application/json",
        forHTTPHeaderField: "Content-Type"
    )

    let post = Day26NewPost(
        title: "SwiftUI",
        body: "Learning APIs",
        userId: 1
    )

    request.httpBody = try JSONEncoder().encode(post)

    let (data, response) =
        try await URLSession.shared.data(for: request)

    guard let http = response as? HTTPURLResponse,
          (200...299).contains(http.statusCode)
    else {
        throw URLError(.badServerResponse)
    }

    let created = try JSONDecoder().decode(
        Day26CreatedPost.self,
        from: data
    )

    return created.id
}