import SwiftUI

struct PaddingExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Default Padding")
                .padding()
                .background(.blue.opacity(0.2))

            Text("20 Points")
                .padding(20)
                .background(.green.opacity(0.2))

            Text("Horizontal Padding")
                .padding(.horizontal, 30)
                .background(.orange.opacity(0.2))

            Text("Vertical Padding")
                .padding(.vertical, 20)
                .background(.purple.opacity(0.2))
        }
    }
}

#Preview {
    PaddingExampleView()
}