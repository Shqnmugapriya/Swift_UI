import SwiftUI
import SwiftData

struct TaskListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \StudyTask.createdAt, order: .reverse) private var tasks: [StudyTask]
    @State private var vm = TaskViewModel()
    @State private var adding = false
    @State private var editing: StudyTask?

    var body: some View {
        @Bindable var bindable = vm
        let visible = vm.visibleTasks(tasks)
        VStack(spacing: 8) {
            Picker("Filter", selection: $bindable.filter) {
                ForEach(TaskFilter.allCases) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            if visible.isEmpty {
                ContentUnavailableView("No tasks", systemImage: "checklist", description: Text("Add a task or change the filter."))
            } else {
                List {
                    ForEach(visible) { task in
                        HStack {
                            Button {
                                vm.toggle(task, context: context)
                            } label: {
                                Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(task.completed ? Color.green : Color.secondary)
                                    .frame(minWidth: 44, minHeight: 44)
                            }
                            .buttonStyle(.borderless)
                            .accessibilityLabel(task.completed ? "Mark pending" : "Mark complete")
                            .accessibilityIdentifier("toggleTask-" + task.title)

                            VStack(alignment: .leading) {
                                Text(task.title).strikethrough(task.completed)
                                Text(task.subject).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button { editing = task } label: {
                                Image(systemName: "pencil").frame(minWidth: 44, minHeight: 44)
                            }
                            .buttonStyle(.borderless)
                            .accessibilityLabel("Edit \(task.title)")
                        }
                    }
                    .onDelete { offsets in
                        vm.delete(offsets.map { visible[$0] }, context: context)
                    }
                }
            }
            if let message = vm.errorMessage {
                Text(message).foregroundStyle(.red).padding(.horizontal)
            }
        }
        .navigationTitle("My Tasks")
        .searchable(text: $bindable.search)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { adding = true } label: { Image(systemName: "plus") }
                    .accessibilityLabel("Add task")
                    .accessibilityIdentifier("addTask")
            }
        }
        .sheet(isPresented: $adding) {
            TaskEditorView(vm: vm)
        }
        .sheet(item: $editing) { task in
            TaskEditorView(vm: vm, editing: task)
        }
    }
}
