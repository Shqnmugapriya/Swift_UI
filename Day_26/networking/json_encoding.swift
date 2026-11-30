import Foundation

struct Day26EncodeUser: Encodable {
    let name: String
    let age: Int
}

let user = Day26EncodeUser(
    name: "Anu",
    age: 21
)

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]

do {
    let data = try encoder.encode(user)

    print(String(decoding: data, as: UTF8.self))
} catch {
    print(error.localizedDescription)
}