import SwiftUI

struct Day24RotationEffectView: View {
    @State private var angle = 0.0

    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "arrow.up")
                .font(.system(size: 70))
                .rotationEffect(.degrees(angle))

            Button("Rotate 90 degrees") {
                withAnimation(.easeInOut) {
                    angle += 90
                }
            }
        }
    }
}

#Preview {
    Day24RotationEffectView()
}