import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class TaskViewModel {
    var search = ""
    var filter: TaskFilter = .all
    var errorMessage: String?

    func visibleTasks(_ tasks: [StudyTask]) -> [StudyTask] {
        tasks.filter { task in
            filter.includes(completed: task.completed) &&
            (search.isEmpty || task.title.localizedCaseInsensitiveContains(search) ||
             task.subject.localizedCaseInsensitiveContains(search))
        }
    }

    func save(title: String, subject: String, editing: StudyTask?, context: ModelContext) -> Bool {
        guard let title = TaskRules.normalizedTitle(title) else {
            errorMessage = "Enter a task title."
            return false
        }
        do {
            let repository = TaskRepository(context: context)
            if let editing {
                try repository.update(editing, title: title, subject: subject)
            } else {
                try repository.insert(title: title, subject: subject)
            }
            errorMessage = nil
            return true
        } catch {
            errorMessage = "Could not save task. Try again."
            return false
        }
    }

    func toggle(_ task: StudyTask, context: ModelContext) {
        do { try TaskRepository(context: context).toggle(task); errorMessage = nil }
        catch { errorMessage = "Could not update task." }
    }

    func delete(_ tasks: [StudyTask], context: ModelContext) {
        do { try TaskRepository(context: context).delete(tasks); errorMessage = nil }
        catch { errorMessage = "Could not delete task." }
    }
}
