import SwiftUI
import Observation

@Observable
final class Day25ModernProfile {
    var name = "Student"
}

struct Day25BindableChild: View {
    @Bindable var profile: Day25ModernProfile

    var body: some View {
        TextField("Name", text: $profile.name)
            .textFieldStyle(.roundedBorder)
    }
}

struct Day25BindableExample: View {
    @State private var profile = Day25ModernProfile()

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome, \(profile.name)")

            Day25BindableChild(profile: profile)
        }
        .padding()
    }
}

#Preview {
    Day25BindableExample()
}