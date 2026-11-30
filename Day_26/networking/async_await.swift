import SwiftUI

struct Day26AsyncView: View {
    @State private var message = "Waiting"
    @State private var started = false

    var body: some View {
        VStack(spacing: 20) {
            Text(message)

            Button("Start") {
                started = true
            }
            .disabled(started)
        }
        .task(id: started) {
            guard started else { return }

            message = "Loading..."

            do {
                try await Task.sleep(for: .seconds(2))
                try Task.checkCancellation()

                message = "Completed"
            } catch {
                message = "Cancelled"
            }

            started = false
        }
    }
}

#Preview {
    Day26AsyncView()
}