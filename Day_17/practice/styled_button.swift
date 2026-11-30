import SwiftUI

struct StyledButtonView: View {
    var body: some View {
        Button {
            print("Continue button tapped!")
        } label: {
            Label("Continue", systemImage: "arrow.right")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .shadow(color: .blue.opacity(0.3),
                        radius: 8, x: 0, y: 4)
        }
        .buttonStyle(.plain)
        .padding()
    }
}

#Preview {
    StyledButtonView()
}