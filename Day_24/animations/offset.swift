import SwiftUI

struct Day24OffsetView: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 60) {
            RoundedRectangle(cornerRadius: 12)
                .fill(.teal)
                .frame(width: 70, height: 70)
                .offset(
                    x: moved ? 80 : -80,
                    y: moved ? 15 : -15
                )
                .animation(.easeInOut, value: moved)

            Button("Change position") {
                moved.toggle()
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    Day24OffsetView()
}