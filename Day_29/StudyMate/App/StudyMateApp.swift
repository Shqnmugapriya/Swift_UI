import Foundation
import SwiftUI
import SwiftData

@main
struct StudyMateApp: App {
    private let container: ModelContainer

    init() {
        do {
            let testing = ProcessInfo.processInfo.arguments.contains("-ui-testing")
            let configuration = ModelConfiguration(isStoredInMemoryOnly: testing)
            container = try ModelContainer(for: StudyTask.self, configurations: configuration)
        } catch {
            // A production app should present a recovery screen for store failures.
            fatalError("Unable to initialize StudyMate storage: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            StudyMateRootView()
        }
        .modelContainer(container)
    }
}
