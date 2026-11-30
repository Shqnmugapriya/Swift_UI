import SwiftUI

struct GradientCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: "swift")
                .font(.system(size: 44))

            Text("SwiftUI Developer")
                .font(.title2)
                .bold()

            Text("Day 18 • Shapes and Gradients")
                .font(.subheadline)

            Divider()
                .overlay(.white.opacity(0.5))

            Label("Keep Learning", systemImage: "star.fill")
                .font(.headline)
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [.indigo, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .shadow(color: .purple.opacity(0.3),
                radius: 12, x: 0, y: 6)
        .padding()
    }
}

#Preview {
    GradientCardView()
}