import SwiftUI
import Observation

struct Day25CartProduct: Identifiable {
    let id: Int
    let name: String
    let price: Int
}

@Observable
final class Day25CartStore {
    let products = [
        Day25CartProduct(
            id: 1,
            name: "Headphones",
            price: 1499
        ),
        Day25CartProduct(
            id: 2,
            name: "Keyboard",
            price: 999
        )
    ]

    var quantities: [Int: Int] = [:]

    var count: Int {
        quantities.values.reduce(0, +)
    }

    var total: Int {
        products.reduce(0) {
            $0 + $1.price * quantities[$1.id, default: 0]
        }
    }

    func add(_ product: Day25CartProduct) {
        quantities[product.id, default: 0] += 1
    }

    func remove(_ product: Day25CartProduct) {
        let quantity = quantities[product.id, default: 0]

        if quantity > 1 {
            quantities[product.id] = quantity - 1
        } else {
            quantities.removeValue(forKey: product.id)
        }
    }
}

struct Day25ShopScreen: View {
    @Environment(Day25CartStore.self) private var cart

    var body: some View {
        List(cart.products) { product in
            VStack(alignment: .leading, spacing: 8) {
                Text(product.name)
                    .font(.headline)

                Text("₹\(product.price)")

                Button("Add to cart") {
                    cart.add(product)
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Shop")
    }
}

struct Day25CartScreen: View {
    @Environment(Day25CartStore.self) private var cart

    var body: some View {
        List {
            ForEach(
                cart.products.filter {
                    cart.quantities[$0.id, default: 0] > 0
                }
            ) { product in
                HStack {
                    Text(product.name)

                    Spacer()

                    Text("×\(cart.quantities[product.id, default: 0])")

                    Button("Remove") {
                        cart.remove(product)
                    }
                    .buttonStyle(.borderless)
                }
            }

            if cart.count == 0 {
                Text("Cart is empty")
            }

            Text("Total: ₹\(cart.total)")
                .font(.headline)
        }
        .navigationTitle("Cart")
    }
}

struct Day25ShoppingCart: View {
    @State private var cart = Day25CartStore()

    var body: some View {
        TabView {
            NavigationStack {
                Day25ShopScreen()
            }
            .tabItem {
                Label("Shop", systemImage: "bag")
            }

            NavigationStack {
                Day25CartScreen()
            }
            .tabItem {
                Label("Cart", systemImage: "cart")
            }
            .badge(cart.count)
        }
        .environment(cart)
    }
}

#Preview {
    Day25ShoppingCart()
}