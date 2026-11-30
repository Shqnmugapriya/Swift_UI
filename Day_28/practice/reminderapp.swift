import SwiftUI

struct Day28ReminderApp: View {

    @State private var title = ""
    @State private var minutes = 1
    @State private var message = ""
    @State private var busy = false

    private let service = Day28NotificationService()

    private let id = "day28.reminder"

    var body: some View {
        NavigationStack {
            Form {
                Section("Reminder") {

                    TextField("Task", text: $title)

                    Stepper(
                        "Minutes: \(minutes)",
                        value: $minutes,
                        in: 1...60
                    )
                }

                Section {
                    Button("Schedule") {

                        let text = title.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        )

                        let seconds = Double(minutes * 60)

                        busy = true

                        Task {
                            defer {
                                busy = false
                            }

                            do {
                                let granted =
                                    try await service.schedule(
                                        id: id,
                                        title: "Reminder",
                                        body: text,
                                        seconds: seconds
                                    )

                                message = granted
                                    ? "Reminder scheduled"
                                    : "Notifications denied"

                            } catch {
                                message = error.localizedDescription
                            }
                        }
                    }
                    .disabled(
                        busy ||
                        title.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )

                    Button(
                        "Cancel pending reminder",
                        role: .destructive
                    ) {
                        service.cancel(id: id)

                        message = "Pending reminder cancelled"
                    }
                    .disabled(busy)

                    Text(message)
                }
            }
            .navigationTitle("Reminder")
        }
    }
}

#Preview {
    Day28ReminderApp()
}