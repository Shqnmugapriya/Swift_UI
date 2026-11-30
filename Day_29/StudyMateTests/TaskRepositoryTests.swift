import XCTest
import SwiftData
@testable import StudyMate

final class TaskRepositoryTests: XCTestCase {
    @MainActor
    func testCRUD() throws {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: StudyTask.self, configurations: config)
        let context = container.mainContext
        let repository = TaskRepository(context: context)
        try repository.insert(title: "Study Swift", subject: "Swift")
        let task = try XCTUnwrap(context.fetch(FetchDescriptor<StudyTask>()).first)
        XCTAssertEqual(task.title, "Study Swift")
        try repository.update(task, title: "Study SwiftUI", subject: "SwiftUI")
        XCTAssertEqual(task.title, "Study SwiftUI")
        try repository.toggle(task)
        XCTAssertTrue(task.completed)
        try repository.delete([task])
        XCTAssertTrue(try context.fetch(FetchDescriptor<StudyTask>()).isEmpty)
    }
}
