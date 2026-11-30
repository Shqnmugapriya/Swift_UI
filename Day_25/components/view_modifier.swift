import SwiftUI

struct Day25TitleModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title2.bold())
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                .indigo,
                in: RoundedRectangle(cornerRadius: 12)
            )
    }
}

struct Day25ModifierExample: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Dashboard")
                .modifier(Day25TitleModifier())

            Text("Settings")
                .modifier(Day25TitleModifier())
        }
        .padding()
    }
}

#Preview {
    Day25ModifierExample()
}