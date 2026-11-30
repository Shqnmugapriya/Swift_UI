import SwiftUI

struct AlertExampleView: View {
    @State private var showAlert = false

    var body: some View {
        Button("Save") {
            showAlert = true
        }
        .buttonStyle(.borderedProminent)
        .alert("Saved", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Demo save action completed.")
        }
    }
}

#Preview {
    AlertExampleView()
}