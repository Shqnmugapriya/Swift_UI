import SwiftUI

struct Day24LoadingAnimationView: View {
    @State private var spinning = false
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    var body: some View {
        VStack(spacing: 20) {
            Circle()
                .trim(from: 0, to: 0.7)
                .stroke(
                    .blue,
                    style: StrokeStyle(
                        lineWidth: 7,
                        lineCap: .round
                    )
                )
                .frame(width: 70, height: 70)
                .rotationEffect(
                    .degrees(spinning ? 360 : 0)
                )
                .animation(
                    reduceMotion ? nil :
                        .linear(duration: 1)
                        .repeatForever(autoreverses: false),
                    value: spinning
                )
                .accessibilityHidden(true)

            Text("Loading...")
        }
        .onAppear {
            spinning = !reduceMotion
        }
        .onDisappear {
            spinning = false
        }
    }
}

#Preview {
    Day24LoadingAnimationView()
}