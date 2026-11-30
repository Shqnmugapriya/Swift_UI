import SwiftUI
import Foundation
import Observation

// MARK: - Model

struct Day26APIUser: Identifiable, Decodable, Sendable {
    let id: Int
    let name: String
    let email: String
}

// MARK: - Service

struct Day26UserService {

    func fetchUsers() async throws -> [Day26APIUser] {

        let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        )!

        let (data, response) =
            try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode)
        else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(
            [Day26APIUser].self,
            from: data
        )
    }
}

// MARK: - ViewModel

@MainActor
@Observable
final class Day26UserViewModel {

    private let service = Day26UserService()

    private(set) var users: [Day26APIUser] = []

    private(set) var isLoading = false

    private(set) var errorMessage: String?

    func load() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            users = try await service.fetchUsers()

        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = error.localizedDescription
        }
    }
}

// MARK: - View

struct Day26UserListView: View {

    @State private var vm = Day26UserViewModel()

    @State private var attempt = 0

    var body: some View {

        NavigationStack {

            Group {

                if vm.isLoading {

                    ProgressView("Loading users...")

                } else if let error = vm.errorMessage {

                    VStack {
                        Text(error)

                        Button("Retry") {
                            attempt += 1
                        }
                    }

                } else {

                    List(vm.users) { user in

                        VStack(alignment: .leading) {

                            Text(user.name)
                                .font(.headline)

                            Text(user.email)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .refreshable {
                        await vm.load()
                    }
                }
            }
            .navigationTitle("Users")
            .task(id: attempt) {
                await vm.load()
            }
        }
    }
}

#Preview {
    Day26UserListView()
}