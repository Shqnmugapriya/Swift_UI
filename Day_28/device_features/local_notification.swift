import SwiftUI
import UserNotifications

struct Day28NotificationService {

    func schedule(
        id: String,
        title: String,
        body: String,
        seconds: TimeInterval
    ) async throws -> Bool {

        let center = UNUserNotificationCenter.current()

        guard try await center.requestAuthorization(
            options: [.alert, .sound, .badge]
        ) else {
            return false
        }

        let content = UNMutableNotificationContent()

        content.title = title
        content.body = body
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: max(1, seconds),
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: id,
            content: content,
            trigger: trigger
        )

        try await center.add(request)

        return true
    }

    func cancel(id: String) {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(
                withIdentifiers: [id]
            )
    }
}

struct Day28NotificationView: View {
    @State private var message = ""
    @State private var busy = false

    var body: some View {
        VStack(spacing: 16) {
            Button("Notify in 10 seconds") {
                busy = true

                Task {
                    defer {
                        busy = false
                    }

                    do {
                        let granted =
                            try await Day28NotificationService()
                                .schedule(
                                    id: "day28.sample",
                                    title: "SwiftUI",
                                    body: "Keep learning!",
                                    seconds: 10
                                )

                        message = granted
                            ? "Scheduled. Background the app to see it."
                            : "Permission denied"

                    } catch {
                        message = error.localizedDescription
                    }
                }
            }
            .disabled(busy)

            Text(message)
        }
        .padding()
    }
}

#Preview {
    Day28NotificationView()
}