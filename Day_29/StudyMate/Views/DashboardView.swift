import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query private var tasks: [StudyTask]
    let openTasks: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Your study planner").foregroundStyle(.secondary)
                ProgressCard(completed: tasks.filter { $0.completed }.count, total: tasks.count)
                Grid(horizontalSpacing: 12, verticalSpacing: 12) {
                    GridRow {
                        stat("Total tasks", tasks.count, "clipboard")
                        stat("Completed", tasks.filter { $0.completed }.count, "checkmark.circle")
                    }
                }
                Button("Manage study tasks", action: openTasks)
                    .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("StudyMate")
    }

    private func stat(_ title: String, _ count: Int, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon).foregroundStyle(.indigo).accessibilityHidden(true)
            Text("\(count)").font(.title.bold())
            Text(title).font(.subheadline)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .combine)
    }
}
