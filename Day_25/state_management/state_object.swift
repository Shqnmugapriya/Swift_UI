import SwiftUI
import Combine

final class Day25OwnedModel: ObservableObject {
    @Published var count = 0
}

struct Day25StateObjectExample: View {
    @StateObject private var model = Day25OwnedModel()

    @State private var showDetails = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Count: \(model.count)")

            Button("Increase") {
                model.count += 1
            }

            Toggle("Show details",
                   isOn: $showDetails)

            if showDetails {
                Text("Model remains the same")
            }
        }
        .padding()
    }
}

#Preview {
    Day25StateObjectExample()
}