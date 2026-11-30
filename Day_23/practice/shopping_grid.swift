import SwiftUI

struct Day23Product: Identifiable {
    let id: Int
    let name: String
    let price: Int
    let symbol: String
}

struct ShoppingGridPracticeView: View {

    @State private var cartCount = 0

    let columns = [
        GridItem(.adaptive(minimum: 140), spacing: 12)
    ]

    let products = [
        Day23Product(
            id: 1, name: "Headphones",
            price: 1499, symbol: "headphones"
        ),

        Day23Product(
            id: 2, name: "Watch",
            price: 2499, symbol: "applewatch"
        ),

        Day23Product(
            id: 3, name: "Keyboard",
            price: 999, symbol: "keyboard"
        ),

        Day23Product(
            id: 4, name: "Mouse",
            price: 599, symbol: "computermouse"
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {

                LazyVGrid(columns: columns, spacing: 12) {

                    ForEach(products) { product in

                        VStack(alignment: .leading, spacing: 10) {

                            Image(systemName: product.symbol)
                                .font(.system(size: 40))
                                .foregroundStyle(.blue)
                                .frame(maxWidth: .infinity)
                                .frame(height: 90)
                                .background(
                                    .blue.opacity(0.1),
                                    in: RoundedRectangle(
                                        cornerRadius: 10
                                    )
                                )

                            Text(product.name)
                                .font(.headline)

                            Text("₹\(product.price)")
                                .font(.subheadline)

                            Button {
                                cartCount += 1
                            } label: {
                                Text("Add to Cart")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding(12)
                        .background(
                            .background,
                            in: RoundedRectangle(
                                cornerRadius: 14
                            )
                        )
                        .overlay {
                            RoundedRectangle(cornerRadius: 14)
                                .strokeBorder(
                                    .gray.opacity(0.2),
                                    lineWidth: 1
                                )
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Shop")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Label("\(cartCount)", systemImage: "cart")
                }
            }
        }
    }
}

#Preview {
    ShoppingGridPracticeView()
}