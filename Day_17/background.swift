import SwiftUI

struct BackgroundExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Blue Background")
                .foregroundStyle(.white)
                .padding()
                .background(.blue)

            Text("Yellow Background")
                .foregroundStyle(.black)
                .padding()
                .background(.yellow)

            Text("Rounded Background")
                .padding()
                .background(.purple.opacity(0.2),
                            in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    BackgroundExampleView()
}