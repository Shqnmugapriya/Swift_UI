import SwiftUI

struct Day25GenericContainer<Content: View>: View {
    let content: Content

    var body: some View {
        content
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                Color.orange.opacity(0.12),
                in: RoundedRectangle(cornerRadius: 14)
            )
    }
}

struct Day25GenericExample: View {
    var body: some View {
        VStack(spacing: 15) {
            Day25GenericContainer(
                content: Text("Hello SwiftUI")
            )

            Day25GenericContainer(
                content: Image(systemName: "star.fill")
                    .font(.largeTitle)
            )
        }
        .padding()
    }
}

#Preview {
    Day25GenericExample()
}