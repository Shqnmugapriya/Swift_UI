import SwiftUI

struct LazyVGridExampleView: View {

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {

                ForEach(1...20, id: \.self) { number in

                    Text("Item \(number)")
                        .frame(maxWidth: .infinity)
                        .frame(height: 100)
                        .background(.blue.opacity(0.15))
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                }
            }
            .padding()
        }
    }
}

#Preview {
    LazyVGridExampleView()
}