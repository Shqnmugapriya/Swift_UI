import SwiftUI

struct StateUpdateExampleView: View {

    @State private var name = "Guest"
    @State private var isOnline = false

    var body: some View {
        VStack(spacing: 20) {

            Text("Welcome, \(name)")
                .font(.title2)
                .bold()

            Text(isOnline ? "Online" : "Offline")
                .foregroundStyle(isOnline ? .green : .red)

            Button("Change Name") {
                name = "Priya"
            }
            .buttonStyle(.borderedProminent)

            Button("Change Status") {
                isOnline.toggle()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

#Preview {
    StateUpdateExampleView()
}