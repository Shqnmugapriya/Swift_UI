import SwiftUI

struct Day28LabelView: View {
    @State private var liked = false

    var body: some View {
        Button {
            liked.toggle()
        } label: {
            Image(systemName:
                liked ? "heart.fill" : "heart"
            )
            .font(.largeTitle)
            .foregroundStyle(.red)
        }
        .accessibilityLabel(
            liked ? "Unlike" : "Like"
        )
        .accessibilityValue(
            liked ? "Liked" : "Not liked"
        )
    }
}

#Preview {
    Day28LabelView()
}