import SwiftUI

struct EllipseExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Ellipse()
                .fill(.teal)
                .frame(width: 200, height: 100)

            Ellipse()
                .fill(.purple)
                .frame(width: 80, height: 140)
        }
        .padding()
    }
}

#Preview {
    EllipseExampleView()
}