import SwiftData

@MainActor
struct TaskRepository {
    let context: ModelContext

    func insert(title: String, subject: String) throws {
        context.insert(StudyTask(title: title, subject: subject))
        try persist()
    }

    func update(_ task: StudyTask, title: String, subject: String) throws {
        task.title = title
        task.subject = subject
        try persist()
    }

    func toggle(_ task: StudyTask) throws {
        task.completed.toggle()
        try persist()
    }

    func delete(_ tasks: [StudyTask]) throws {
        for task in tasks { context.delete(task) }
        try persist()
    }

    private func persist() throws {
        do { try context.save() }
        catch { context.rollback(); throw error }
    }
}
