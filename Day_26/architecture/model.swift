import SwiftUI

struct Day26Student: Identifiable {
    let id: Int
    let name: String
    let mark: Int
}

struct Day26ModelView: View {
    let student = Day26Student(
        id: 1,
        name: "Anu",
        mark: 90
    )

    var body: some View {
        VStack {
            Text(student.name)
            Text("Mark: \(student.mark)")
        }
    }
}

#Preview {
    Day26ModelView()
}