import SwiftUI
import Foundation

struct PracticeStudent: Identifiable {
    let id = UUID()
    let name: String
    let mark: Int
}

struct StudentListPracticeView: View {
    @State private var search = ""

    let students = [
        PracticeStudent(name: "Anu", mark: 90),
        PracticeStudent(name: "Kavin", mark: 75),
        PracticeStudent(name: "Meena", mark: 35)
    ]

    var filteredStudents: [PracticeStudent] {
        students.filter {
            search.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredStudents) { student in
                HStack {
                    Image(systemName: "person.circle.fill")
                        .font(.title)
                        .foregroundStyle(.blue)

                    VStack(alignment: .leading) {
                        Text(student.name)
                            .font(.headline)

                        Text("Mark: \(student.mark)")
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text(student.mark >= 40 ? "Pass" : "Fail")
                        .foregroundStyle(
                            student.mark >= 40
                            ? Color.green
                            : Color.red
                        )
                }
            }
            .navigationTitle("Students")
            .searchable(text: $search)
        }
    }
}

#Preview {
    StudentListPracticeView()
}