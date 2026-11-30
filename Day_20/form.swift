import SwiftUI

struct FormExampleView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var notifications = true
    @State private var message = ""

    var body: some View {
        Form {
            Section("Personal Details") {
                TextField("Name", text: $name)
                TextField("Email", text: $email)
            }

            Section("Preferences") {
                Toggle("Notifications",
                       isOn: $notifications)
            }

            Section {
                Button("Save") {
                    message = "Form saved for this demo"
                }
                .disabled(
                    name.trimmingCharacters(
                        in: .whitespacesAndNewlines
                    ).isEmpty
                )

                if !message.isEmpty {
                    Text(message)
                        .foregroundStyle(.green)
                }
            }
        }
    }
}

#Preview {
    FormExampleView()
}