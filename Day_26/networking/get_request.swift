import SwiftUI

struct Day26GetPost: Decodable {
    let id: Int
    let title: String
}

struct Day26GETView: View {
    @State private var output = "Loading..."

    var body: some View {
        Text(output)
            .padding()
            .task {
                do {
                    let url = URL(
                        string: "https://jsonplaceholder.typicode.com/posts/1"
                    )!

                    let (data, response) =
                        try await URLSession.shared.data(from: url)

                    guard let http = response as? HTTPURLResponse,
                          (200...299).contains(http.statusCode)
                    else {
                        throw Day26APIError.httpStatus(http.statusCode)
                    }

                    let post = try JSONDecoder().decode(
                        Day26GetPost.self,
                        from: data
                    )

                    output = post.title

                } catch {
                    output = error.localizedDescription
                }
            }
    }
}

#Preview {
    Day26GETView()
}