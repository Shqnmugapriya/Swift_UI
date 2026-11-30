import SwiftUI
import Observation

@Observable
final class Day25ModernCounter {
    var count = 0

    func increment() {
        count += 1
    }
}

struct Day25ObservableExample: View {
    @State private var model = Day25ModernCounter()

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
    Day25ObservableExample()
}