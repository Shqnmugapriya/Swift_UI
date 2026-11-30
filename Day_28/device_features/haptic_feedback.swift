import SwiftUI

struct Day28HapticView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(count)")

            Button("Increase") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
        }
        .sensoryFeedback(.selection, trigger: count)
    }
}

#Preview {
    Day28HapticView()
}