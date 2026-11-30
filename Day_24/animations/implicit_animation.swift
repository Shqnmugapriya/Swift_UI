import SwiftUI

struct Day24ImplicitAnimationView: View {
    @State private var active = false

    var body: some View {
        VStack(spacing: 24) {
            RoundedRectangle(cornerRadius: 16)
                .fill(active ? Color.green : Color.purple)
                .frame(width: 120, height: 120)
                .opacity(active ? 1 : 0.4)
                .animation(.easeInOut(duration: 0.6),
                           value: active)

            Button("Change") {
                active.toggle()
            }
        }
    }
}

#Preview {
    Day24ImplicitAnimationView()
}