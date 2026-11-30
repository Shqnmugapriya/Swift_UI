import SwiftUI

struct BindingExampleView: View {

    @State private var isEnabled = false

    var body: some View {
        VStack(spacing: 20) {

            Toggle("Enable notifications",
                   isOn: $isEnabled)

            Text(isEnabled
                 ? "Notifications enabled"
                 : "Notifications disabled")

            Button("Reset") {
                isEnabled = false
            }
        }
        .padding()
    }
}

#Preview {
    BindingExampleView()
}