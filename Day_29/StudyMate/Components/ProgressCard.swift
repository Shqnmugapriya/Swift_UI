import SwiftUI

struct ProgressCard: View {
    let completed: Int
    let total: Int

    var body: some View {
        let progress = TaskRules.progress(completed: completed, total: total)
        VStack(alignment: .leading, spacing: 12) {
            Text("Study progress").font(.headline)
            Text(progress.formatted(.percent.precision(.fractionLength(0))))
                .font(.largeTitle.bold())
            ProgressView(value: progress).tint(.white)
            Text("\(completed) of \(total) tasks completed")
                .font(.subheadline)
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 20)
        )
        .accessibilityElement(children: .combine)
    }
}
