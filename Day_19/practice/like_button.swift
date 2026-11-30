import SwiftUI

struct LikeButtonPracticeView: View {

    @State private var isLiked = false

    var body: some View {
        VStack(spacing: 15) {

            Button {
                isLiked.toggle()

            } label: {

                Image(systemName:
                      isLiked ? "heart.fill" : "heart")
                    .font(.system(size: 70))
                    .foregroundStyle(
                        isLiked ? Color.red : Color.gray
                    )
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isLiked ? "Unlike" : "Like")

            Text(isLiked ? "Liked" : "Tap to like")
                .font(.headline)
        }
        .padding()
    }
}

#Preview {
    LikeButtonPracticeView()
}