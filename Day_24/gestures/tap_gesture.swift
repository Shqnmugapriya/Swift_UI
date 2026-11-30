import SwiftUI

struct Day24TapGestureView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Circle()
                .fill(.blue)
                .frame(width: 120, height: 120)
                .onTapGesture {
                    count += 1
                }
                .accessibilityAddTraits(.isButton)
                .accessibilityLabel("Increase tap count")
                .accessibilityAction {
                    count += 1
                }

            Text("Taps: \(count)")
        }
    }
}

#Preview {
    Day24TapGestureView()
}