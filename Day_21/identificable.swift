import SwiftUI
import Foundation

struct ListStudent: Identifiable {
    let id = UUID()
    let name: String
    let course: String
}

struct IdentifiableExampleView: View {
    let students = [
        ListStudent(name: "Anu", course: "Swift"),
        ListStudent(name: "Kavin", course: "Java"),
        ListStudent(name: "Anu", course: "Python")
    ]

    var body: some View {
        List(students) { student in
            VStack(alignment: .leading) {
                Text(student.name)
                    .font(.headline)

                Text(student.course)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    IdentifiableExampleView()
}