import Foundation

protocol Day27AuthService: Sendable {
    func login(
        email: String,
        password: String
    ) async throws -> String
}

enum Day27AuthError: LocalizedError {
    case invalidCredentials

    var errorDescription: String? {
        "Invalid demo credentials"
    }
}

struct Day27MockAuthService: Day27AuthService {

    func login(
        email: String,
        password: String
    ) async throws -> String {

        guard email == "student@example.com",
              password == "demo1234"
        else {
            throw Day27AuthError.invalidCredentials
        }

        return "demo-" + UUID().uuidString
    }
}