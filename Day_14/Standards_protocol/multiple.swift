struct Student: Identifiable,
                Equatable,
                Comparable,
                CustomStringConvertible {

    let id: Int
    let name: String
    let marks: Int

    var description: String {
        "\(name): \(marks) marks"
    }

    static func < (lhs: Student, rhs: Student) -> Bool {
        lhs.marks < rhs.marks
    }
}

let students = [
    Student(id: 1, name: "Priya", marks: 90),
    Student(id: 2, name: "Anu", marks: 75),
    Student(id: 3, name: "Kavi", marks: 85)
]

print(students[0])

print(students[0] == students[1])

for student in students.sorted() {
    print(student)
}