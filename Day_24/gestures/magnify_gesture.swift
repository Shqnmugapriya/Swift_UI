import SwiftUI

struct Day24MagnifyGestureView: View {
    @GestureState private var scale: CGFloat = 1

    var body: some View {
        Image(systemName: "photo")
            .font(.system(size: 80))
            .foregroundStyle(.blue)
            .scaleEffect(scale)
            .gesture(
                MagnifyGesture()
                    .updating($scale) { value, state, _ in
                        state = value.magnification
                    }
            )
    }
}

#Preview {
    Day24MagnifyGestureView()
}