import Foundation

enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case pending = "Pending"
    case done = "Done"
    var id: String { rawValue }

    func includes(completed: Bool) -> Bool {
        switch self {
        case .all: return true
        case .pending: return !completed
        case .done: return completed
        }
    }
}
