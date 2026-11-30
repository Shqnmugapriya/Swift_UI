import SwiftUI
import Combine

final class Day25Session: ObservableObject {
    @Published var username = "Guest"
}

struct Day25SessionHome: View {
    @EnvironmentObject private var session: Day25Session

    var body: some View {
        Text("Welcome, \(session.username)")
    }
}

struct Day25SessionProfile: View {
    @EnvironmentObject private var session: Day25Session

    var body: some View {
        TextField("Name", text: $session.username)
            .textFieldStyle(.roundedBorder)
            .padding()
    }
}

struct Day25EnvironmentObjectExample: View {
    @StateObject private var session = Day25Session()

    var body: some View {
        TabView {
            Day25SessionHome()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            Day25SessionProfile()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
        .environmentObject(session)
    }
}

#Preview {
    Day25EnvironmentObjectExample()
}