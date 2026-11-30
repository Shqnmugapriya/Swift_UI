struct Student: Comparable {
    var marks: Int

    static func < (lhs: Student, rhs: Student) -> Bool {
        return lhs.marks < rhs.marks
    }
}

let student1 = Student(marks: 85)
let student2 = Student(marks: 60)

print(student1 > student2)
print(student1 < student2)

// sorts
let students = [
    Student(marks: 85),
    Student(marks: 60),
    Student(marks: 95),
    Student(marks: 70)
]

let sortedStudents = students.sorted()

for student in sortedStudents {
    print(student.marks)
}

// descending
let marks = [85, 60, 95, 70]

print(marks.sorted(by: >))