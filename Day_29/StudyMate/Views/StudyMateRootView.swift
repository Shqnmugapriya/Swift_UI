import SwiftUI
import SwiftData

struct StudyMateRootView: View {
    @AppStorage("studymate.darkMode") private var darkMode = false
    @State private var selection = 0

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack {
                DashboardView { selection = 1 }
            }
            .tabItem { Label("Home", systemImage: "house") }
            .tag(0)

            NavigationStack { TaskListView() }
                .tabItem { Label("Tasks", systemImage: "checklist") }
                .tag(1)

            NavigationStack { SettingsView() }
                .tabItem { Label("Settings", systemImage: "gearshape") }
                .tag(2)
        }
        .tint(.indigo)
        .preferredColorScheme(darkMode ? .dark : nil)
    }
}

#Preview {
    StudyMateRootView()
        .modelContainer(for: StudyTask.self, inMemory: true)
}
