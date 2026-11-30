struct Student: CustomStringConvertible {
    var name: String
    var age: Int

    var description: String {
        return "\(name) is \(age) years old"
    }
}

let student = Student(name: "Priya", age: 20)

print(student)

struct Product: CustomStringConvertible {
    var name: String
    var price: Double

    var description: String {
        "\(name) costs ₹\(price)"
    }
}

let product = Product(name: "Laptop", price: 55000)

print(product)