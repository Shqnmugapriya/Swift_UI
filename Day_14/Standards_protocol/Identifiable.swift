struct Student: Identifiable {
    let id: Int
    let name: String
}

let students = [
    Student(id: 1, name: "Priya"),
    Student(id: 2, name: "Anu"),
    Student(id: 3, name: "Kavi")
]

for student in students {
    print("\(student.id): \(student.name)")
}