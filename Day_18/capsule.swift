import SwiftUI

struct CapsuleExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Capsule()
                .fill(.orange)
                .frame(width: 200, height: 50)

            Text("Available")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .background(.green, in: Capsule())
        }
        .padding()
    }
}

#Preview {
    CapsuleExampleView()
}