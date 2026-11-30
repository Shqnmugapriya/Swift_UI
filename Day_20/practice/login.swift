import SwiftUI

struct LoginPracticeView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var message = ""

    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 70))
                .foregroundStyle(.blue)

            Text("Login")
                .font(.largeTitle.bold())

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button("Login") {
                validateLogin()
            }
            .buttonStyle(.borderedProminent)
            .disabled(email.isEmpty || password.isEmpty)

            Text(message)
                .font(.subheadline)
        }
        .padding(24)
    }

    func validateLogin() {
        if !email.contains("@") {
            message = "Enter a valid email"

        } else if password.count < 8 {
            message = "Use at least 8 characters"

        } else {
            message = "Input validation passed (demo only)"
        }
    }
}

#Preview {
    LoginPracticeView()
}