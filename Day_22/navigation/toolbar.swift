import SwiftUI

struct ToolbarExampleView: View {
    @State private var count = 0

    var body: some View {
        NavigationStack {
            Text("Count: \(count)")
                .font(.largeTitle)
                .navigationTitle("Counter")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            count += 1
                        } label: {
                            Image(systemName: "plus")
                        }
                        .accessibilityLabel("Increase count")
                    }

                    ToolbarItem(placement: .topBarLeading) {
                        Button("Reset") {
                            count = 0
                        }
                    }
                }
        }
    }
}

#Preview {
    ToolbarExampleView()
}