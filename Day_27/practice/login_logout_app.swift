import SwiftUI

struct Day27LoginLogoutView: View {

    @State private var session = Day27Session()

    @State private var email = ""
    @State private var password = ""
    @State private var attempt = 0

    var body: some View {
        VStack(spacing: 16) {

            if session.signedIn {

                Text("Demo Dashboard")
                    .font(.title)

                Button("Logout") {
                    session.logout()
                }

            } else {

                Text("Demo Login")
                    .font(.title)

                Text("student@example.com / demo1234")
                    .font(.caption)

                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)

                Button("Login") {
                    attempt += 1
                }
                .buttonStyle(.borderedProminent)
                .disabled(
                    session.busy ||
                    email.isEmpty ||
                    password.isEmpty
                )

                if session.busy {
                    ProgressView()
                }
            }

            Text(session.message)
        }
        .padding()
        .task {
            session.restoreDemo()
        }
        .task(id: attempt) {
            guard attempt > 0 else { return }

            await session.login(
                email: email,
                password: password
            )

            password = ""
        }
    }
}

#Preview {
    Day27LoginLogoutView()
}