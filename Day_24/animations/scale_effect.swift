import SwiftUI

struct Day24ScaleEffectView: View {
    @State private var large = false

    var body: some View {
        VStack(spacing: 40) {
            Image(systemName: "star.fill")
                .font(.system(size: 55))
                .foregroundStyle(.yellow)
                .scaleEffect(large ? 1.6 : 1)
                .animation(.easeInOut, value: large)

            Button("Scale") {
                large.toggle()
            }
        }
    }
}

#Preview {
    Day24ScaleEffectView()
}