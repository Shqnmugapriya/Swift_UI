import SwiftUI

struct OverlayExampleView: View {
    var body: some View {
        VStack(spacing: 25) {
            RoundedRectangle(cornerRadius: 15)
                .fill(.blue)
                .frame(width: 200, height: 100)
                .overlay {
                    Text("Overlay Text")
                        .bold()
                        .foregroundStyle(.white)
                }

            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)
                .overlay(alignment: .bottomTrailing) {
                    Circle()
                        .fill(.green)
                        .frame(width: 20, height: 20)
                }
        }
    }
}

#Preview {
    OverlayExampleView()
}