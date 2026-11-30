import SwiftUI

struct MenuExampleView: View {
    @State private var selection = "None"

    var body: some View {
        VStack(spacing: 20) {
            Menu("Options") {
                Button("Edit") {
                    selection = "Edit"
                }

                Button("Share") {
                    selection = "Share"
                }

                Button("Delete", role: .destructive) {
                    selection = "Delete"
                }
            }

            Text("Selected: \(selection)")
        }
    }
}

#Preview {
    MenuExampleView()
}