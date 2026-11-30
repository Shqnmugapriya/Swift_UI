import SwiftUI

struct Day26URLSessionView: View {
    @State private var output = "Loading..."

    var body: some View {
        ScrollView {
            Text(output)
                .padding()
        }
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
                    throw URLError(.badServerResponse)
                }

                output = String(decoding: data, as: UTF8.self)

            } catch {
                output = error.localizedDescription
            }
        }
    }
}

#Preview {
    Day26URLSessionView()
}