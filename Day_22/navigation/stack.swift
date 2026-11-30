import SwiftUI

struct NavigationStackExampleView: View {
    var body: some View {
        NavigationStack {
            Text("Home Screen")
                .navigationTitle("Home")
        }
    }
}

#Preview {
    NavigationStackExampleView()
}