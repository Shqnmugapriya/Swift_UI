import SwiftUI

struct ToggleExampleView: View {
    @State private var notifications = false
    @State private var darkMode = false

    var body: some View {
        VStack(spacing: 20) {
            Toggle("Notifications", isOn: $notifications)
                .tint(.green)

            Toggle("Dark Mode", isOn: $darkMode)

            Text(notifications
                 ? "Notifications ON"
                 : "Notifications OFF")
        }
        .padding()
        .preferredColorScheme(darkMode ? .dark : .light)
    }
}

#Preview {
    ToggleExampleView()
}