import SwiftUI

struct SpacingExampleView: View {
    var body: some View {
        VStack(spacing: 30) {

            HStack(spacing: 5) {
                Text("A")
                Text("B")
                Text("C")
            }

            HStack(spacing: 30) {
                Text("A")
                Text("B")
                Text("C")
            }

            VStack(spacing: 20) {
                Text("First")
                Text("Second")
            }
        }
        .padding()
    }
}

#Preview {
    SpacingExampleView()
}