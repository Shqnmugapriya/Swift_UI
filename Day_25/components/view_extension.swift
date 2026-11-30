import SwiftUI

extension View {
    func day25CardStyle() -> some View {
        self
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                Color.blue.opacity(0.1),
                in: RoundedRectangle(cornerRadius: 12)
            )
    }
}

struct Day25ExtensionExample: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Learning SwiftUI")
                .day25CardStyle()

            Label("Completed",
                  systemImage: "checkmark.circle")
                .day25CardStyle()
        }
        .padding()
    }
}

#Preview {
    Day25ExtensionExample()
}