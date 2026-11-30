struct Product: Equatable {
    let name: String
    let price: Int
}

let a = Product(name: "Pen", price: 10)
let b = Product(name: "Pen", price: 10)

print(a == b)