import SwiftUI

struct Day24ZoomImageView: View {
    @State private var savedScale: CGFloat = 1
    @GestureState private var pinchScale: CGFloat = 1

    var body: some View {
        VStack(spacing: 25) {
            Text("Pinch to zoom or double tap to reset")

            Image(systemName: "mountain.2.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.blue)
                .frame(width: 160, height: 120)
                .scaleEffect(
                    min(3, max(1, savedScale * pinchScale))
                )
                .frame(width: 280, height: 280)
                .clipped()
                .gesture(
                    MagnifyGesture()
                        .updating($pinchScale) { value, state, _ in
                            state = value.magnification
                        }
                        .onEnded { value in
                            savedScale = min(
                                3,
                                max(1, savedScale *
                                    value.magnification)
                            )
                        }
                )
                .onTapGesture(count: 2) {
                    withAnimation(.easeInOut) {
                        savedScale = 1
                    }
                }

            Button("Reset zoom") {
                savedScale = 1
            }
        }
        .padding()
    }
}

#Preview {
    Day24ZoomImageView()
}