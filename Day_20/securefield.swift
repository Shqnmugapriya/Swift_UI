import SwiftUI

struct SecureFieldExampleView: View {
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            SecureField("Enter password", text: $password)
                .textFieldStyle(.roundedBorder)

            Text("Password length: \(password.count)")

            Button("Clear") {
                password = ""
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

#Preview {
    SecureFieldExampleView()
}