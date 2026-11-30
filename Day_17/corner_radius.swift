import SwiftUI

struct CornerRadiusExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Square Corners")
                .padding()
                .background(.blue)
                .foregroundStyle(.white)

            Text("Rounded Corners")
                .padding()
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            Text("Capsule Shape")
                .padding()
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(Capsule())
        }
    }
}

#Preview {
    CornerRadiusExampleView()
}