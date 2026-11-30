import SwiftUI

struct Day25CustomButton: View {
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(color)
                .clipShape(
                    RoundedRectangle(cornerRadius: 12)
                )
        }
        .buttonStyle(.plain)
    }
}

struct Day25ButtonExample: View {
    @State private var message = "Select an action"

    var body: some View {
        VStack(spacing: 15) {
            Day25CustomButton(
                title: "Login",
                color: .blue
            ) {
                message = "Login selected"
            }

            Day25CustomButton(
                title: "Register",
                color: .green
            ) {
                message = "Register selected"
            }

            Day25CustomButton(
                title: "Delete",
                color: .red
            ) {
                message = "Delete selected"
            }

            Text(message)
        }
        .padding()
    }
}

#Preview {
    Day25ButtonExample()
}