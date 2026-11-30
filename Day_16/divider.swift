import SwiftUI

struct DividerExampleView: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Personal Details")
                .font(.title2)

            Divider()

            Text("Name: Priya")
            Text("Course: SwiftUI")

            Divider()

            HStack {
                Text("Home")

                Divider()
                    .frame(height: 25)

                Text("Profile")
            }
        }
        .padding()
    }
}

#Preview {
    DividerExampleView()
}