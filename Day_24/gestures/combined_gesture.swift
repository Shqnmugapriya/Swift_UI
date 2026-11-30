import SwiftUI

struct Day24CombinedGestureView: View {
    @GestureState private var scale: CGFloat = 1
    @GestureState private var angle: Angle = .zero

    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(.indigo)
            .frame(width: 120, height: 120)
            .scaleEffect(scale)
            .rotationEffect(angle)
            .gesture(
                MagnifyGesture()
                    .updating($scale) { value, state, _ in
                        state = value.magnification
                    }
                    .simultaneously(
                        with: RotateGesture()
                            .updating($angle) { value, state, _ in
                                state = value.rotation
                            }
                    )
            )
    }
}

#Preview {
    Day24CombinedGestureView()
}