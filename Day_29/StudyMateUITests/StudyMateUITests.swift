import XCTest

final class StudyMateUITests: XCTestCase {
    @MainActor
    func testAddTask() {
        let app = XCUIApplication()
        app.launchArguments.append("-ui-testing")
        app.launch()
        app.tabBars.buttons["Tasks"].tap()
        app.buttons["addTask"].tap()
        let title = app.textFields["taskTitle"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        title.tap()
        title.typeText("Learn SwiftUI")
        app.buttons["saveTask"].tap()
        XCTAssertTrue(app.staticTexts["Learn SwiftUI"].waitForExistence(timeout: 5))
        let toggle = app.buttons["toggleTask-Learn SwiftUI"]
        XCTAssertTrue(toggle.exists)
        toggle.tap()
        XCTAssertEqual(toggle.label, "Mark pending")
    }
}
