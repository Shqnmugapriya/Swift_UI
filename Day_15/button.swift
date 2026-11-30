import SwiftUI

struct ButtonExampleView: View {
    var body: some View {
        VStack(spacing: 20) {

            Button("Click Me") {
                print("Button clicked!")
            }

            Button("Login") {
                print("Login button clicked!")
            }
            .buttonStyle(.borderedProminent)

            Button {
                print("Favorite button clicked!")
            } label: {
                Label("Favorite", systemImage: "heart.fill")
            }
            .buttonStyle(.bordered)
            .tint(.red)
        }
        .padding()
    }
}

#Preview {
    ButtonExampleView()
}