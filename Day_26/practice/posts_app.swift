// Model
struct Day26BlogPost: Identifiable, Decodable, Sendable {
    let id: Int
    let title: String
    let body: String
}

// Service
protocol Day26PostService: Sendable {
    func fetchPosts() async throws -> [Day26BlogPost]
}

// Api
struct Day26LivePostService: Day26PostService {

    func fetchPosts() async throws -> [Day26BlogPost] {

        let url = URL(
            string: "https://jsonplaceholder.typicode.com/posts"
        )!

        let (data, response) =
            try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode)
        else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(
            [Day26BlogPost].self,
            from: data
        )
    }
}

// Viewmodel
@MainActor
@Observable
final class Day26PostsViewModel {

    private let service: any Day26PostService

    private(set) var posts: [Day26BlogPost] = []

    private(set) var loading = false

    private(set) var error: String?

    init(service: any Day26PostService =
            Day26LivePostService()) {
        self.service = service
    }

    func load() async {

        guard !loading else { return }

        loading = true
        error = nil

        defer {
            loading = false
        }

        do {
            posts = try await service.fetchPosts()

        } catch {
            guard !Task.isCancelled else { return }

            self.error = error.localizedDescription
        }
    }
}

// view
struct Day26PostsApp: View {

    @State private var vm = Day26PostsViewModel()

    @State private var search = ""

    @State private var attempt = 0

    var filtered: [Day26BlogPost] {
        vm.posts.filter {
            search.isEmpty ||
            $0.title.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if vm.loading {

                    ProgressView("Loading posts...")

                } else if let error = vm.error {

                    VStack {
                        Text(error)

                        Button("Retry") {
                            attempt += 1
                        }
                    }

                } else {

                    List(filtered) { post in

                        NavigationLink {
                            ScrollView {
                                Text(post.body)
                                    .padding()
                            }
                            .navigationTitle("Post \(post.id)")

                        } label: {
                            Text(post.title)
                        }
                    }
                    .searchable(text: $search)
                    .refreshable {
                        await vm.load()
                    }
                }
            }
            .navigationTitle("Posts")
            .task(id: attempt) {
                await vm.load()
            }
        }
    }
}

#Preview {
    Day26PostsApp()
}