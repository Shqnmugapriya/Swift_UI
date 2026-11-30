import SwiftUI

struct Day24SpringAnimationView: View {
    @State private var expanded = false

    var body: some View {
        VStack(spacing: 30) {
            RoundedRectangle(cornerRadius: 18)
                .fill(.purple)
                .frame(width: 100, height: 100)
                .scaleEffect(expanded ? 1.5 : 1)

            Button("Bounce") {
                withAnimation(
                    .spring(
                        response: 0.5,
                        dampingFraction: 0.45
                    )
                ) {
                    expanded.toggle()
                }
            }
        }
    }
}

#Preview {
    Day24SpringAnimationView()
}