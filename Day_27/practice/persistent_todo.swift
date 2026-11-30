import SwiftUI
import SwiftData
import Foundation

@Model
final class Day27Todo {
    var title: String
    var completed: Bool
    var createdAt: Date

    init(title: String) {
        self.title = title
        self.completed = false
        self.createdAt = .now
    }
}

struct Day27PersistentTodo: View {

    @Environment(\.modelContext)
    private var context

    @Query(
        sort: \Day27Todo.createdAt,
        order: .reverse
    )
    private var tasks: [Day27Todo]

    @State private var title = ""
    @State private var message = ""

    var body: some View {
        NavigationStack {
            VStack {

                HStack {
                    TextField("New task", text: $title)
                        .textFieldStyle(.roundedBorder)

                    Button("Add", action: add)
                }
                .padding()

                List {
                    ForEach(tasks) { task in

                        Button {
                            task.completed.toggle()
                            save()

                        } label: {
                            Label(
                                task.title,
                                systemImage:
                                    task.completed
                                    ? "checkmark.circle.fill"
                                    : "circle"
                            )
                            .strikethrough(task.completed)
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete { offsets in
                        for index in offsets {
                            context.delete(tasks[index])
                        }

                        save()
                    }
                }

                Text(
                    "\(tasks.filter { $0.completed }.count) / \(tasks.count) completed"
                )

                Text(message)
                    .foregroundStyle(.red)
            }
            .navigationTitle("Persistent To-Do")
            .toolbar {
                EditButton()
            }
        }
    }

    private func add() {
        let value = title.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !value.isEmpty else { return }

        context.insert(Day27Todo(title: value))

        if save() {
            title = ""
        }
    }

    @discardableResult
    private func save() -> Bool {
        do {
            try context.save()

            message = ""
            return true

        } catch {
            context.rollback()

            message = error.localizedDescription
            return false
        }
    }
}

#Preview {
    Day27PersistentTodo()
        .modelContainer(
            for: Day27Todo.self,
            inMemory: true
        )
}