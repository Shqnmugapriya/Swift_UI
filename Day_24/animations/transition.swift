import SwiftUI

struct Day24TransitionView: View {
    @State private var show = false

    var body: some View {
        VStack(spacing: 20) {
            Button(show ? "Hide" : "Show") {
                withAnimation(.easeInOut) {
                    show.toggle()
                }
            }

            if show {
                Text("Hello SwiftUI")
                    .padding()
                    .background(
                        .blue.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                    .transition(
                        .move(edge: .bottom)
                            .combined(with: .opacity)
                    )
            }
        }
        .padding()
    }
}

#Preview {
    Day24TransitionView()
}