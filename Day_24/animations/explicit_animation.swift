import SwiftUI

struct Day24ExplicitAnimationView: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 24) {
            Circle()
                .fill(.orange)
                .frame(width: 60, height: 60)
                .offset(x: moved ? 90 : -90)

            Button("Move") {
                withAnimation(.easeInOut(duration: 0.5)) {
                    moved.toggle()
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    Day24ExplicitAnimationView()
}