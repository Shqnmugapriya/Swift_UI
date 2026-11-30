import SwiftUI

struct Day24DoubleTapView: View {
    @State private var liked = false

    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: liked ? "heart.fill" : "heart")
                .font(.system(size: 75))
                .foregroundStyle(
                    liked ? Color.red : Color.gray
                )
                .onTapGesture(count: 2) {
                    liked.toggle()
                }
                .accessibilityLabel("Toggle like")
                .accessibilityAddTraits(.isButton)
                .accessibilityAction {
                    liked.toggle()
                }

            Text(liked ? "Liked" : "Double tap the heart")
        }
    }
}

#Preview {
    Day24DoubleTapView()
}