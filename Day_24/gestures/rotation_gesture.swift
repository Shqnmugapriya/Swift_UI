import SwiftUI

struct Day24RotationGestureView: View {
    @State private var angle: Angle = .zero
    @GestureState private var delta: Angle = .zero

    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(.purple)
            .frame(width: 150, height: 100)
            .rotationEffect(angle + delta)
            .gesture(
                RotateGesture()
                    .updating($delta) { value, state, _ in
                        state = value.rotation
                    }
                    .onEnded { value in
                        angle += value.rotation
                    }
            )
    }
}

#Preview {
    Day24RotationGestureView()
}