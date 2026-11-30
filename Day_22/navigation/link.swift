import SwiftUI

struct NavigationLinkExampleView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Home Screen")

                NavigationLink("Open Profile") {
                    LinkProfileView()
                }
            }
            .navigationTitle("Home")
        }
    }
}

struct LinkProfileView: View {
    var body: some View {
        Text("Welcome to Profile")
            .navigationTitle("Profile")
    }
}

#Preview {
    NavigationLinkExampleView()
}