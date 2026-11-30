import Foundation
import SwiftData

@Model
final class StudyTask {
    var title: String
    var subject: String
    var completed: Bool
    var createdAt: Date

    init(title: String, subject: String, completed: Bool = false) {
        self.title = title
        self.subject = subject
        self.completed = completed
        self.createdAt = .now
    }
}
