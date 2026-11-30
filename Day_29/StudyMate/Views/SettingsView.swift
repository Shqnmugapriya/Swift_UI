import SwiftUI

struct SettingsView: View {
    @AppStorage("studymate.darkMode") private var darkMode = false

    var body: some View {
        Form {
            Section("Appearance") {
                Toggle("Dark Mode", isOn: $darkMode)
            }
            Section("About") {
                LabeledContent("Version", value: "1.0")
                Text("StudyMate stores study tasks locally on your device.")
            }
        }
        .navigationTitle("Settings")
    }
}
