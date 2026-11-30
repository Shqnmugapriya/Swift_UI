# Day 29 — StudyMate

Educational iOS 17+ SwiftUI source project (not an existing .xcodeproj). Local study planner with MVVM, SwiftData, CRUD, search/filter, progress, theme and accessibility. No server, accounts or external dependencies. The app starts empty. The chat preview uses sample data and is not the native app.

## Xcode setup (Mac)
1. Create an iOS App project named **StudyMate** with SwiftUI and Swift. Choose no storage template (or remove generated model code). Include XCTest unit/UI test targets, or add them using File > New > Target. Set minimum deployment iOS 17 or newer.
2. Remove generated app entry and ContentView from the app target. Add all Swift files inside `StudyMate/` to the app target, keeping folder organization. Ensure only one `@main` exists.
3. Add `StudyMateTests/` files to the unit test target only, and `StudyMateUITests/` files to the UI test target only. The app module must be StudyMate; change `@testable import` if renamed. Enable testability for the Debug build.
4. Select an iPhone simulator, Cmd+R to run; Cmd+U to test. For UI tests the `-ui-testing` launch argument creates a fresh in-memory database so real data is not modified.
5. For real persistence checks, launch without that argument, add a task, stop and launch the app again. Preview uses memory-only storage.

Windows: edit files and push to GitHub, but Apple SwiftUI/SwiftData/XCUITest require Xcode and an Apple SDK. This folder is not intended to be combined in the same target as Day 15's @main.

## Limits
No native Xcode build/test executed here. App launch uses a fatal error on database initialization failure; a production app should provide recovery UI. Data is local only; no cloud sync, auth, notifications or API needed for this scope. The dark mode switch off follows the system. UI preview in chat may differ from iOS. See Guides for testing and deployment.
