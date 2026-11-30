protocol Greetable {
    func greet()
}

struct Student: Greetable {
    func greet() {
        print("Hello, student!")
    }
}

let student = Student()
student.greet()