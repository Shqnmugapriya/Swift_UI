import SwiftUI

struct Day24LongPressView: View {
    @State private var pressed = false

    var body: some View {
        VStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 15)
                .fill(pressed ? Color.green : Color.orange)
                .frame(width: 180, height: 100)
                .overlay {
                    Text("Hold for 1 second")
                }
                .onLongPressGesture(minimumDuration: 1) {
                    pressed.toggle()
                }
                .accessibilityAddTraits(.isButton)
                .accessibilityAction {
                    pressed.toggle()
                }

            Text(pressed ? "Activated" : "Waiting")
        }
    }
}

#Preview {
    Day24LongPressView()
}