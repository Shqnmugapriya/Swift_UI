import SwiftUI

struct Day27AppStorageView: View {
    @AppStorage("day27.darkMode")
    private var darkMode = false

    var body: some View {
        Toggle("Dark Mode", isOn: $darkMode)
            .padding()
            .preferredColorScheme(
                darkMode ? .dark : .light
            )
    }
}

#Preview {
    Day27AppStorageView()
}