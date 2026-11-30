import SwiftUI

struct Day28DynamicTypeView: View {

    @ScaledMetric(relativeTo: .body)
    private var iconSize = 30.0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: "book.fill")
                    .font(.system(size: iconSize))

                Text("SwiftUI Learning")
                    .font(.title)

                Text("Text adapts to your preferred reading size.")
                    .font(.body)
            }
            .padding()
            .frame(
                maxWidth: .infinity,
                alignment: .leading
            )
        }
    }
}

#Preview {
    Day28DynamicTypeView()
        .environment(
            \.dynamicTypeSize,
            .accessibility2
        )
}