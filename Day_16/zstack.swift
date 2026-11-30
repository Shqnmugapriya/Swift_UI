import SwiftUI

struct ZStackExampleView: View {
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.blue)
                .frame(width: 220, height: 220)

            Circle()
                .fill(.orange)
                .frame(width: 150, height: 150)

            Text("Hello")
                .font(.title)
                .bold()
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    ZStackExampleView()
}