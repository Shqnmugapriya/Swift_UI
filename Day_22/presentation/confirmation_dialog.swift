import SwiftUI

struct ConfirmationDialogExampleView: View {
    @State private var showConfirmation = false
    @State private var itemExists = true

    var body: some View {
        VStack(spacing: 20) {
            Text(itemExists ? "Sample note" : "Note deleted")

            Button("Delete", role: .destructive) {
                showConfirmation = true
            }
            .disabled(!itemExists)
        }
        .confirmationDialog(
            "Delete this note?",
            isPresented: $showConfirmation,
            titleVisibility: .visible
        ) {
            Button("Delete", role: .destructive) {
                itemExists = false
            }

            Button("Cancel", role: .cancel) { }
        }
    }
}

#Preview {
    ConfirmationDialogExampleView()
}