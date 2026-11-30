import SwiftUI

struct Day27ValidationView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var message = ""

    var body: some View {
        Form {
            TextField("Sample email", text: $email)
                .textInputAutocapitalization(.never)

            SecureField(
                "Sample password",
                text: $password
            )

            Button("Validate") {
                if email.contains("@")
                    && password.count >= 8 {

                    message = "Basic input check passed"

                } else {
                    message = "Check inputs"
                }
            }

            Text(message)
        }
    }
}

#Preview {
    Day27ValidationView()
}