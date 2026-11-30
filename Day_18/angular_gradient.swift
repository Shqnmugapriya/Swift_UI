import SwiftUI

struct AngularGradientExampleView: View {
    var body: some View {
        Circle()
            .fill(
                AngularGradient(
                    colors: [.red, .yellow, .green,
                             .blue, .purple, .red],
                    center: .center
                )
            )
            .frame(width: 200, height: 200)
    }
}

#Preview {
    AngularGradientExampleView()
}