import SwiftUI

struct RadialGradientExampleView: View {
    var body: some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [.yellow, .orange, .red],
                    center: .center,
                    startRadius: 0,
                    endRadius: 100
                )
            )
            .frame(width: 200, height: 200)
    }
}

#Preview {
    RadialGradientExampleView()
}