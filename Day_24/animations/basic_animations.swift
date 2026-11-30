import SwiftUI

struct Day24BasicAnimationView: View {
    @State private var expanded = false

    var body: some View {
        VStack(spacing: 24) {
            Circle()
                .fill(.blue)
                .frame(
                    width: expanded ? 150 : 70,
                    height: expanded ? 150 : 70
                )
                .animation(
                    .easeInOut(duration: 0.5),
                    value: expanded
                )

            Button("Animate") {
                expanded.toggle()
            }
        }
        .padding()
    }
}

#Preview {
    Day24BasicAnimationView()
}