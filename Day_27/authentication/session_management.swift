import SwiftUI
import Observation

@MainActor
@Observable
final class Day27Session {

    private let service: any Day27AuthService
    private let keychain = Day27Keychain()

    private(set) var signedIn = false
    private(set) var busy = false
    private(set) var message = ""

    init(service: any Day27AuthService =
            Day27MockAuthService()) {
        self.service = service
    }

    func restoreDemo() {
        guard !busy else { return }

        do {
            signedIn = try keychain.read()?
                .hasPrefix("demo-") == true

            message = ""
        } catch {
            signedIn = false
            message = "Unable to read demo session"
        }
    }

    func login(
        email: String,
        password: String
    ) async {

        guard !busy else { return }

        busy = true
        message = ""

        defer {
            busy = false
        }

        do {
            let token = try await service.login(
                email: email,
                password: password
            )

            try Task.checkCancellation()
            try keychain.save(token)

            signedIn = true

        } catch {
            message = "Demo login failed"
        }
    }

    func logout() {
        do {
            try keychain.delete()

            signedIn = false
            message = ""

        } catch {
            message = "Could not clear session"
        }
    }
}