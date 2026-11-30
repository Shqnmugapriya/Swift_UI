import SwiftUI

struct ScrollViewExampleView: View {
    var body: some View {
        VStack(spacing: 20) {

            ScrollView(.vertical) {
                VStack(spacing: 10) {
                    ForEach(1...20, id: \.self) { number in
                        Text("Item \(number)")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.blue.opacity(0.15))
                            .clipShape(
                                RoundedRectangle(cornerRadius: 10)
                            )
                    }
                }
                .padding()
            }

            ScrollView(.horizontal) {
                HStack(spacing: 15) {
                    ForEach(1...10, id: \.self) { number in
                        Text("Card \(number)")
                            .frame(width: 100, height: 80)
                            .background(.orange.opacity(0.2))
                            .clipShape(
                                RoundedRectangle(cornerRadius: 10)
                            )
                    }
                }
                .padding()
            }
            .frame(height: 120)
        }
    }
}

#Preview {
    ScrollViewExampleView()
}