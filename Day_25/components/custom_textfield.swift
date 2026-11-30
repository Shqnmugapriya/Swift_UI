import SwiftUI

struct Day25CustomTextField: View {
    let placeholder: String
    let icon: String

    @Binding var text: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(.gray)

            TextField(placeholder, text: $text)
        }
        .padding()
        .background(
            Color.gray.opacity(0.1),
            in: RoundedRectangle(cornerRadius: 10)
        )
    }
}

struct Day25TextFieldExample: View {
    @State private var name = ""
    @State private var email = ""

    var body: some View {
        VStack(spacing: 15) {
            Day25CustomTextField(
                placeholder: "Name",
                icon: "person",
                text: $name
            )

            Day25CustomTextField(
                placeholder: "Email",
                icon: "envelope",
                text: $email
            )

            Text("Welcome, \(name)")
        }
        .padding()
    }
}

#Preview {
    Day25TextFieldExample()
}