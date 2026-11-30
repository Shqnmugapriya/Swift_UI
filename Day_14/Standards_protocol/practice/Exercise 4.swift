struct Course: Identifiable {
    let id: Int
    let title: String
}

let course = Course(id: 1, title: "SwiftUI")

print(course.id)
print(course.title)