import SwiftUI

struct Day27SceneStorageView: View {
    @SceneStorage("day27.tab")
    private var tab = 0

    var body: some View {
        TabView(selection: $tab) {
            Text("Home")
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

            Text("Profile")
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(1)
        }
    }
}

#Preview {
    Day27SceneStorageView()
}