# Testing and debugging
Unit tests: TaskRulesTests (title, progress, filter). Integration test: TaskRepositoryTests (SwiftData CRUD in memory). UI test: StudyMateUITests (add and complete task). Cmd+U runs tests; Cmd+R runs the app. Use Test navigator to inspect failures.

Manual checks: empty title disabled; whitespace trimmed; add/edit; mark complete; filter pending/done; search title/subject; delete from filtered list; restart app and verify persisted data; change theme; test VoiceOver and larger text. Test empty and long titles, and check on real device. Use breakpoints, debug console, View Debugger and Instruments for diagnosis; never log secrets.

Apple: https://developer.apple.com/documentation/xcode/adding-tests-to-your-xcode-project
