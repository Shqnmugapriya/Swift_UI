import SwiftUI

struct SpacerExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Home")

                Spacer()

                Text("Settings")
            }

            HStack {
                Image(systemName: "person.fill")

                Text("Profile")

                Spacer()

                Image(systemName: "chevron.right")
            }
        }
        .padding()
    }
}

#Preview {
    SpacerExampleView()
}