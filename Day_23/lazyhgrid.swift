import SwiftUI

struct LazyHGridExampleView: View {

    let rows = [
        GridItem(.fixed(80)),
        GridItem(.fixed(80))
    ]

    var body: some View {
        ScrollView(.horizontal) {

            LazyHGrid(rows: rows, spacing: 12) {

                ForEach(1...20, id: \.self) { number in

                    Text("Item \(number)")
                        .frame(width: 110, height: 80)
                        .background(.green.opacity(0.2))
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                }
            }
            .padding()
        }
        .frame(height: 220)
    }
}

#Preview {
    LazyHGridExampleView()
}