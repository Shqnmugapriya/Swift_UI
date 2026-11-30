import SwiftUI

struct LazyHStackExampleView: View {
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 15) {
                ForEach(1...100, id: \.self) { number in
                    VStack(spacing: 12) {
                        Image(systemName: "play.rectangle.fill")
                            .font(.system(size: 40))

                        Text("Video \(number)")
                    }
                    .foregroundStyle(.white)
                    .frame(width: 150, height: 120)
                    .background(.indigo)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 15)
                    )
                }
            }
            .padding()
        }
        .frame(height: 160)
    }
}

#Preview {
    LazyHStackExampleView()
}