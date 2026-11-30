import SwiftUI
import Observation

// MARK: - Model

struct Day26Score {
    var marks = 0
}

// MARK: - ViewModel

@Observable
final class Day26ScoreViewModel {
    private(set) var score = Day26Score()

    var result: String {
        score.marks >= 40 ? "Pass" : "Fail"
    }

    func addMarks() {
        score.marks = min(100, score.marks + 10)
    }
}

// MARK: - View

struct Day26MVVMView: View {
    @State private var vm = Day26ScoreViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Marks: \(vm.score.marks)")

            Text(vm.result)

            Button("Add 10 marks", action: vm.addMarks)
        }
    }
}

#Preview {
    Day26MVVMView()
}