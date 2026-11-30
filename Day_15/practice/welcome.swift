import SwiftUI

struct WelcomeView: View {
    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "swift")
                .font(.system(size: 80))
                .foregroundStyle(.orange)

            Text("Welcome to SwiftUI")
                .font(.largeTitle)
                .bold()

            Text("Start your iOS development journey")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Get Started") {
                print("Learning started!")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    WelcomeView()
}