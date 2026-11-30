import SwiftUI

struct ShadowExampleView: View {
    var body: some View {
        VStack(spacing: 35) {
            Text("Default Shadow")
                .padding(20)
                .background(.white)
                .foregroundStyle(.black)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(radius: 5)

            Text("Custom Shadow")
                .padding(20)
                .background(.white)
                .foregroundStyle(.black)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .shadow(color: .blue.opacity(0.35),
                        radius: 10, x: 0, y: 6)
        }
        .padding()
    }
}

#Preview {
    ShadowExampleView()
}