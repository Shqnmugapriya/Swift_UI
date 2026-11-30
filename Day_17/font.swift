import SwiftUI

struct FontExampleView: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Large Title")
                .font(.largeTitle)

            Text("Title")
                .font(.title)

            Text("Headline")
                .font(.headline)

            Text("Body Text")
                .font(.body)

            Text("Caption")
                .font(.caption)

            Text("Custom Font")
                .font(.system(size: 28, weight: .bold,
                              design: .rounded))

            Text("Italic Text")
                .italic()
        }
        .padding()
    }
}

#Preview {
    FontExampleView()
}