import SwiftUI

struct FullScreenCoverExampleView: View {
    @State private var showCover = false

    var body: some View {
        Button("Open Full Screen") {
            showCover = true
        }
        .fullScreenCover(isPresented: $showCover) {
            VStack(spacing: 20) {
                Text("Full Screen View")
                    .font(.largeTitle)

                Button("Close") {
                    showCover = false
                }
            }
        }
    }
}

#Preview {
    FullScreenCoverExampleView()
}