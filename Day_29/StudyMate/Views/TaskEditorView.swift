import SwiftUI
import SwiftData

struct TaskEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    let vm: TaskViewModel
    let editing: StudyTask?
    @State private var title: String
    @State private var subject: String
    private let subjects = ["Swift", "SwiftUI", "DSA", "SQL", "Other"]

    init(vm: TaskViewModel, editing: StudyTask? = nil) {
        self.vm = vm
        self.editing = editing
        _title = State(initialValue: editing?.title ?? "")
        _subject = State(initialValue: editing?.subject ?? "SwiftUI")
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Task title", text: $title)
                    .accessibilityIdentifier("taskTitle")
                Picker("Subject", selection: $subject) {
                    ForEach(subjects, id: \.self) { Text($0).tag($0) }
                }
                if let message = vm.errorMessage {
                    Text(message).foregroundStyle(.red)
                }
            }
            .navigationTitle(editing == nil ? "New Task" : "Edit Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if vm.save(title: title, subject: subject, editing: editing, context: context) {
                            dismiss()
                        }
                    }
                    .disabled(TaskRules.normalizedTitle(title) == nil)
                    .accessibilityIdentifier("saveTask")
                }
            }
            .onAppear { vm.errorMessage = nil }
        }
    }
}
