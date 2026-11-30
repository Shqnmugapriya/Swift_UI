struct Product: Equatable {
    var name: String
    var price: Int
}

let product1 = Product(name: "Book", price: 200)
let product2 = Product(name: "Book", price: 200)
let product3 = Product(name: "Pen", price: 20)

print(product1 == product2)
print(product1 == product3)

struct Student: Equatable {
    var id: Int
    var name: String

    static func == (lhs: Student, rhs: Student) -> Bool {
        return lhs.id == rhs.id
    }
}

let student1 = Student(id: 1, name: "Priya")
let student2 = Student(id: 1, name: "Anu")

print(student1 == student2)