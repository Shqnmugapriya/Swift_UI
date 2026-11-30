import SwiftUI

struct DismissExampleView: View {
    @State private var showSheet = false

    var body: some View {
        Button("Open Details") {
            showSheet = true
        }
        .sheet(isPresented: $showSheet) {
            DismissDetailsView()
        }
    }
}

struct DismissDetailsView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("Details Screen")

            Button("Close") {
                dismiss()
            }
        }
    }
}

#Preview {
    DismissExampleView()
}