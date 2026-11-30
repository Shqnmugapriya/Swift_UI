import SwiftUI

struct Day27DefaultsView: View {
    @State private var name =
        UserDefaults.standard.string(
            forKey: "day27.name"
        ) ?? ""

    var body: some View {
        VStack(spacing: 16) {
            TextField("Name", text: $name)
                .textFieldStyle(.roundedBorder)

            Button("Save") {
                UserDefaults.standard.set(
                    name, forKey: "day27.name"
                )
            }

            Button("Reload") {
                name = UserDefaults.standard.string(
                    forKey: "day27.name"
                ) ?? ""
            }

            Button("Clear") {
                UserDefaults.standard.removeObject(
                    forKey: "day27.name"
                )
                name = ""
            }
        }
        .padding()
    }
}

#Preview {
    Day27DefaultsView()
}