import SwiftUI

struct ConditionalExampleView: View {

    @State private var isLoggedIn = false

    var body: some View {
        VStack(spacing: 20) {

            if isLoggedIn {

                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.green)

                Text("Welcome back!")
                    .font(.title2)

            } else {

                Image(systemName: "person.circle")
                    .font(.system(size: 60))

                Text("Please log in")
                    .font(.title2)
            }

            Button(isLoggedIn ? "Logout" : "Login") {
                isLoggedIn.toggle()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ConditionalExampleView()
}