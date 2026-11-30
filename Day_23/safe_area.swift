import SwiftUI

struct SafeAreaExampleView: View {
    var body: some View {

        ZStack {
            LinearGradient(
                colors: [.indigo, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                Text("Safe Area Example")
                    .font(.title.bold())

                Spacer()

                Text("Content stays inside the safe area")
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(.white)
            .padding()
        }
        .safeAreaInset(edge: .bottom) {

            Button("Continue") {
                print("Continue tapped")
            }
            .buttonStyle(.borderedProminent)
            .padding()
            .frame(maxWidth: .infinity)
            .background(.regularMaterial)
        }
    }
}

#Preview {
    SafeAreaExampleView()
}