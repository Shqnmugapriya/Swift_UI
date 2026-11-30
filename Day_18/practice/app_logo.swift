import SwiftUI

struct LearningLogoView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 35)
                .fill(
                    LinearGradient(
                        colors: [.orange, .red],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Circle()
                .strokeBorder(.white.opacity(0.5), lineWidth: 2)
                .frame(width: 110, height: 110)

            Image(systemName: "swift")
                .font(.system(size: 65))
                .foregroundStyle(.white)
        }
        .frame(width: 180, height: 180)
        .shadow(color: .orange.opacity(0.4),
                radius: 10, x: 0, y: 5)
    }
}

#Preview {
    LearningLogoView()
}