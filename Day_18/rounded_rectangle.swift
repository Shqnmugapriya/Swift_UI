import SwiftUI

struct RoundedRectangleExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            RoundedRectangle(cornerRadius: 10)
                .fill(.blue)
                .frame(width: 220, height: 80)

            RoundedRectangle(cornerRadius: 25)
                .fill(.purple)
                .frame(width: 220, height: 80)

            RoundedRectangle(cornerRadius: 20)
                .fill(.orange)
                .frame(width: 220, height: 80)
                .shadow(radius: 5)
        }
        .padding()
    }
}

#Preview {
    RoundedRectangleExampleView()
}