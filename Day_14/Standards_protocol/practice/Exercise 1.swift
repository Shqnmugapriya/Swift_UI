struct Book: CustomStringConvertible {
    let title: String
    let author: String

    var description: String {
        "\(title) by \(author)"
    }
}

let book = Book(title: "Swift Basics", author: "Alex")
print(book)