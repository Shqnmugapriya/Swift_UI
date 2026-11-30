import Foundation

enum TaskRules {
    static func normalizedTitle(_ title: String) -> String? {
        let result = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return result.isEmpty ? nil : result
    }

    static func progress(completed: Int, total: Int) -> Double {
        guard total > 0 else { return 0 }
        return Double(max(0, min(completed, total))) / Double(total)
    }
}
