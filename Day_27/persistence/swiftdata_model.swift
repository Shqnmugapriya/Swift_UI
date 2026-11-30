import SwiftUI
import SwiftData
import Foundation

@Model
final class Day27Note {
    var title: String
    var createdAt: Date

    init(title: String, createdAt: Date = .now) {
        self.title = title
        self.createdAt = createdAt
    }
}