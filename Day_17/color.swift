import SwiftUI

struct ColorExampleView: View {
    var body: some View {
        VStack(spacing: 15) {
            Text("Red Text")
                .foregroundStyle(.red)

            Text("Blue Text")
                .foregroundStyle(.blue)

            Text("Green Text")
                .foregroundStyle(.green)

            Text("Primary Color")
                .foregroundStyle(.primary)

            Text("Secondary Color")
                .foregroundStyle(.secondary)

            Text("Custom RGB Color")
                .foregroundStyle(
                    Color(red: 0.5, green: 0.2, blue: 0.8)
                )

            Image(systemName: "heart.fill")
                .font(.system(size: 50))
                .foregroundStyle(.pink)
        }
        .padding()
    }
}

#Preview {
    ColorExampleView()
}