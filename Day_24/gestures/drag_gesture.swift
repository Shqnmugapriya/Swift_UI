import SwiftUI

struct Day24DragGestureView: View {
    @GestureState private var translation: CGSize = .zero

    var body: some View {
        Circle()
            .fill(.blue)
            .frame(width: 90, height: 90)
            .offset(translation)
            .gesture(
                DragGesture()
                    .updating($translation) { value, state, _ in
                        state = value.translation
                    }
            )
            .frame(maxWidth: .infinity,
                   maxHeight: .infinity)
    }
}

#Preview {
    Day24DragGestureView()
}