import SwiftUI

struct Day25ReusableLogin: View {
    @State private var email = ""
    @State private var password = ""
    @State private var message = ""

    var body: some View {
        VStack(spacing: 16) {
            Text("Login")
                .font(.largeTitle.bold())

            Day25CustomTextField(
                placeholder: "Email",
                icon: "envelope",
                text: $email
            )
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Day25CustomButton(
                title: "Login",
                color: .blue
            ) {
                message = email.contains("@")
                    && password.count >= 8
                    ? "Validation passed (demo only)"
                    : "Check email and password"
            }
            .disabled(email.isEmpty || password.isEmpty)

            Text(message)
        }
        .padding()
    }
}

#Preview {
    Day25ReusableLogin()
}