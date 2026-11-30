import SwiftUI

struct Day25EnvironmentExample: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: 15) {
            Image(systemName:
                colorScheme == .dark
                ? "moon.stars.fill"
                : "sun.max.fill"
            )
            .font(.largeTitle)

            Text(colorScheme == .dark
                 ? "Dark Mode"
                 : "Light Mode")
        }
        .padding()
    }
}

#Preview {
    Day25EnvironmentExample()
        .preferredColorScheme(.dark)
}