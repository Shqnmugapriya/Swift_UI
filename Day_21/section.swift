import SwiftUI

struct SectionExampleView: View {
    var body: some View {
        List {
            Section("Programming") {
                Text("Swift")
                Text("Java")
            }

            Section("Databases") {
                Text("MySQL")
                Text("SQLite")
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    SectionExampleView()
}