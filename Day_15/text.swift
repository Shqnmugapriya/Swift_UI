import SwiftUI

struct TextExampleView: View {

    let name = "Priya"
    let course = "SwiftUI"

    var body: some View {
        VStack(spacing: 15) {

            Text("Hello, World!")

            Text("Welcome to SwiftUI")
                .font(.largeTitle)
                .bold()

            Text("Name: \(name)")

            Text("Course: \(course)")
                .foregroundStyle(.blue)

            Text("Keep Learning!")
                .italic()
        }
        .padding()
    }
}

#Preview {
    TextExampleView()
}