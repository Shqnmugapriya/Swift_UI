import SwiftUI

struct LabelExampleView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            Label("Home", systemImage: "house.fill")

            Label("Profile", systemImage: "person.fill")

            Label("Settings", systemImage: "gearshape.fill")

            Label("Favorites", systemImage: "heart.fill")
                .foregroundStyle(.red)

            Label("Notifications", systemImage: "bell.fill")
                .foregroundStyle(.orange)
        }
        .font(.title2)
        .padding()
    }
}

#Preview {
    LabelExampleView()
}