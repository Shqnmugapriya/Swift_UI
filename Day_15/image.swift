import SwiftUI

struct ImageExampleView: View {
    var body: some View {
        VStack(spacing: 25) {

            Image(systemName: "star.fill")
                .font(.system(size: 60))
                .foregroundStyle(.yellow)

            Image(systemName: "heart.fill")
                .font(.system(size: 60))
                .foregroundStyle(.red)

            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundStyle(.blue)
        }
        .padding()
    }
}

#Preview {
    ImageExampleView()
}