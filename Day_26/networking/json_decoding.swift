import Foundation

struct Day26DecodeUser: Decodable {
    let id: Int
    let name: String
}

let json = #"{"id":1,"name":"Anu"}"#

do {
    let user = try JSONDecoder().decode(
        Day26DecodeUser.self,
        from: Data(json.utf8)
    )

    print(user.name)
} catch {
    print(error.localizedDescription)
}