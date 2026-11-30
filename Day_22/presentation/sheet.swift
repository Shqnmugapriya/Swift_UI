import SwiftUI

struct SheetExampleView: View {
    @State private var showSheet = false

    var body: some View {
        Button("Open Sheet") {
            showSheet = true
        }
        .sheet(isPresented: $showSheet) {
            VStack(spacing: 20) {
                Text("Sheet Screen")
                    .font(.title)

                Button("Close") {
                    showSheet = false
                }
            }
            .presentationDetents([.medium, .large])
        }
    }
}

#Preview {
    SheetExampleView()
}