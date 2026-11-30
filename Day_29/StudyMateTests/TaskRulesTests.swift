import XCTest
@testable import StudyMate

final class TaskRulesTests: XCTestCase {
    func testBlankTitleIsRejected() {
        XCTAssertNil(TaskRules.normalizedTitle("   \n"))
    }
    func testTitleIsTrimmed() {
        XCTAssertEqual(TaskRules.normalizedTitle("  Swift  "), "Swift")
    }
    func testEmptyProgress() {
        XCTAssertEqual(TaskRules.progress(completed: 0, total: 0), 0)
    }
    func testHalfProgress() {
        XCTAssertEqual(TaskRules.progress(completed: 1, total: 2), 0.5, accuracy: 0.0001)
    }
    func testFilter() {
        XCTAssertTrue(TaskFilter.pending.includes(completed: false))
        XCTAssertFalse(TaskFilter.done.includes(completed: false))
    }
}
