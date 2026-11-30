import SwiftUI

struct ParentStateExampleView: View {

    @State private var count = 0

    var body: some View {
        VStack(spacing: 20) {

            Text("Parent count: \(count)")
                .font(.title2)

            ChildCounterView(count: $count)

            Button("Reset from Parent") {
                count = 0
            }
        }
        .padding()
    }
}

struct ChildCounterView: View {

    @Binding var count: Int

    var body: some View {
        Button("Increase from Child") {
            count += 1
        }
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    ParentStateExampleView()
}