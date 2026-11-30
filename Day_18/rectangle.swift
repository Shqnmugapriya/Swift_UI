import SwiftUI

struct RectangleExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Rectangle()
                .fill(.blue)
                .frame(width: 200, height: 100)

            Rectangle()
                .fill(.orange)
                .frame(width: 100, height: 100)

            Rectangle()
                .fill(.green)
                .frame(height: 50)
        }
        .padding()
    }
}

#Preview {
    RectangleExampleView()
}