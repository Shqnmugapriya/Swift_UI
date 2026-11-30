import SwiftUI

struct Day25Panel<Content: View>: View {
    let title: String

    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)

            Divider()

            content
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color.gray.opacity(0.1),
            in: RoundedRectangle(cornerRadius: 14)
        )
    }
}

struct Day25BuilderExample: View {
    var body: some View {
        Day25Panel(title: "Student Details") {
            Text("Course: SwiftUI")

            Label("Learning", systemImage: "book")
        }
        .padding()
    }
}

#Preview {
    Day25BuilderExample()
}