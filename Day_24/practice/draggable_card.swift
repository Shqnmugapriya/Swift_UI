import SwiftUI

struct Day24DraggableCardView: View {
    @State private var offset: CGSize = .zero

    var body: some View {
        VStack(spacing: 20) {
            Text("Drag the card, then release")

            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 200, height: 130)
                .overlay {
                    Label("SwiftUI Card",
                          systemImage: "hand.draw")
                        .foregroundStyle(.white)
                }
                .offset(offset)
                .gesture(
                    DragGesture(coordinateSpace: .global)
                        .onChanged { value in
                            offset = value.translation
                        }
                        .onEnded { _ in
                            withAnimation(.spring()) {
                                offset = .zero
                            }
                        }
                )
        }
        .frame(maxWidth: .infinity,
               maxHeight: .infinity)
    }
}

#Preview {
    Day24DraggableCardView()
}