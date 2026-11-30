import SwiftUI

struct TextFieldExampleView: View {
    @State private var name = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter your name", text: $name)
                .textFieldStyle(.roundedBorder)

            Text("Hello, \(name)!")
                .font(.title2)
        }
        .padding()
    }
}

#Preview {
    TextFieldExampleView()
}