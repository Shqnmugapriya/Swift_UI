import SwiftUI

struct TabViewExampleView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            Text("Home Screen")
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

            Text("Profile Screen")
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(1)

            Text("Settings Screen")
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(2)
        }
    }
}

#Preview {
    TabViewExampleView()
}