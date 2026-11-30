import SwiftUI

struct RegistrationPracticeView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var course = "SwiftUI"
    @State private var acceptedTerms = false
    @State private var message = ""

    var body: some View {
        Form {
            Section("Personal Details") {
                TextField("Name", text: $name)

                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }

            Section("Account") {
                SecureField("Password", text: $password)

                SecureField("Confirm password",
                            text: $confirmPassword)
            }

            Section("Preferences") {
                Picker("Course", selection: $course) {
                    Text("SwiftUI").tag("SwiftUI")
                    Text("Java").tag("Java")
                    Text("Python").tag("Python")
                }

                Toggle("Accept demo terms",
                       isOn: $acceptedTerms)
            }

            Section {
                Button("Register") {
                    validateRegistration()
                }
                .disabled(!acceptedTerms)

                if !message.isEmpty {
                    Text(message)
                }
            }
        }
    }

    func validateRegistration() {
        if name.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty {
            message = "Enter your name"

        } else if !email.contains("@") {
            message = "Enter a valid email"

        } else if password.count < 8 {
            message = "Use at least 8 characters"

        } else if password != confirmPassword {
            message = "Passwords do not match"

        } else if !acceptedTerms {
            message = "Accept the demo terms"

        } else {
            message = "Registration validation passed (demo only)"
        }
    }
}

#Preview {
    RegistrationPracticeView()
}