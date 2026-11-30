import SwiftUI

struct Day24AnimatedHeartView: View {
    @State private var liked = false
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    var body: some View {
        VStack(spacing: 24) {
            Button {
                withAnimation(
                    reduceMotion ? nil : .spring(
                        response: 0.4,
                        dampingFraction: 0.45
                    )
                ) {
                    liked.toggle()
                }
            } label: {
                Image(systemName:
                    liked ? "heart.fill" : "heart"
                )
                .font(.system(size: 65))
                .foregroundStyle(
                    liked ? Color.red : Color.gray
                )
                .scaleEffect(
                    liked && !reduceMotion ? 1.25 : 1
                )
            }
            .buttonStyle(.plain)
            .accessibilityLabel(liked ? "Unlike" : "Like")

            Text(liked ? "Liked" : "Tap to like")
        }
    }
}

#Preview {
    Day24AnimatedHeartView()
}