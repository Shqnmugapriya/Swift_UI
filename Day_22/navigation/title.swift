import SwiftUI

struct NavigationTitleExampleView: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Account")
                Text("Privacy")
                Text("Notifications")
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    NavigationTitleExampleView()
}