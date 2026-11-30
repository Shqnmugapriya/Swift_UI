import SwiftUI

struct OpacityExampleView: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Opacity 1.0")
                .opacity(1.0)

            Text("Opacity 0.5")
                .opacity(0.5)

            Text("Opacity 0.2")
                .opacity(0.2)

            HStack {
                Circle().fill(.blue).opacity(1.0)
                Circle().fill(.blue).opacity(0.5)
                Circle().fill(.blue).opacity(0.2)
            }
            .frame(height: 65)
        }
        .padding()
    }
}

#Preview {
    OpacityExampleView()
}