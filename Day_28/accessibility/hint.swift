import SwiftUI

struct Day28HintView: View {
    @State private var count = 0

    var body: some View {
        VStack {
            Text("Count: \(count)")

            Button("Reset") {
                count = 0
            }
            .accessibilityHint(
                "Resets the count to zero"
            )

            Button("Increase") {
                count += 1
            }
        }
    }
}

#Preview {
    Day28HintView()
}