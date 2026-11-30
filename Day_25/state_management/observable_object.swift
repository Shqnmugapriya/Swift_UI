import SwiftUI
import Combine

final class Day25LegacyCounter: ObservableObject {
    @Published var count = 0

    func increment() {
        count += 1
    }
}

struct Day25ObservableObjectExample: View {
    @StateObject private var model = Day25LegacyCounter()

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(model.count)")
                .font(.title)

            Button("Increase") {
                model.increment()
            }
        }
        .padding()
    }
}

#Preview {
    Day25ObservableObjectExample()
}