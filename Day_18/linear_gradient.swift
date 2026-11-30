import SwiftUI

struct LinearGradientExampleView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(
                    colors: [.blue, .purple],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 260, height: 150)
            .padding()
    }
}

#Preview {
    LinearGradientExampleView()
}