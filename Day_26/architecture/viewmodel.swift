import SwiftUI
import Observation

@Observable
final class Day26CounterModel {
    private(set) var count = 0

    func increment() {
        count += 1
    }

    func reset() {
        count = 0
    }
}

struct Day26ViewModelView: View {
    @State private var model = Day26CounterModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(model.count)")

            Button("Increase", action: model.increment)

            Button("Reset", action: model.reset)
        }
    }
}

#Preview {
    Day26ViewModelView()
}