import SwiftUI
import Combine

final class Day25SharedCounter: ObservableObject {
    @Published var count = 0
}

struct Day25ObservedChild: View {
    @ObservedObject var model: Day25SharedCounter

    var body: some View {
        Button("Increase from child") {
            model.count += 1
        }
    }
}

struct Day25ObservedObjectExample: View {
    @StateObject private var model = Day25SharedCounter()

    var body: some View {
        VStack(spacing: 20) {
            Text("Parent: \(model.count)")

            Day25ObservedChild(model: model)

            Button("Reset") {
                model.count = 0
            }
        }
        .padding()
    }
}

#Preview {
    Day25ObservedObjectExample()
}