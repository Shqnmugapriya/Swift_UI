import SwiftUI
import Foundation

struct LearningTask: Identifiable {
    let id = UUID()
    let title: String
    var isCompleted = false
}

struct TodoListPracticeView: View {
    @State private var newTask = ""
    @State private var tasks: [LearningTask] = []

    var body: some View {
        NavigationStack {
            VStack {

                HStack {
                    TextField("Enter task", text: $newTask)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit(addTask)

                    Button("Add", action: addTask)
                        .buttonStyle(.borderedProminent)
                        .disabled(
                            newTask.trimmingCharacters(
                                in: .whitespacesAndNewlines
                            ).isEmpty
                        )
                }
                .padding()

                List {
                    ForEach($tasks) { $task in
                        Button {
                            task.isCompleted.toggle()
                        } label: {
                            HStack {
                                Image(systemName:
                                    task.isCompleted
                                    ? "checkmark.circle.fill"
                                    : "circle"
                                )
                                .foregroundStyle(
                                    task.isCompleted
                                    ? Color.green
                                    : Color.gray
                                )

                                Text(task.title)
                                    .strikethrough(
                                        task.isCompleted
                                    )
                                    .foregroundStyle(.primary)
                            }
                        }
                        .buttonStyle(.plain)
                        .accessibilityValue(
                            task.isCompleted
                            ? "Completed"
                            : "Pending"
                        )
                    }
                    .onDelete {
                        tasks.remove(atOffsets: $0)
                    }
                    .onMove {
                        tasks.move(
                            fromOffsets: $0,
                            toOffset: $1
                        )
                    }
                }

                Text(
                    "\(tasks.filter { $0.isCompleted }.count) / \(tasks.count) completed"
                )
                .foregroundStyle(.secondary)
                .padding(.bottom)
            }
            .navigationTitle("To-Do List")
            .toolbar {
                EditButton()
            }
        }
    }

    private func addTask() {
        let title = newTask.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !title.isEmpty else {
            return
        }

        tasks.append(LearningTask(title: title))
        newTask = ""
    }
}

#Preview {
    TodoListPracticeView()
}