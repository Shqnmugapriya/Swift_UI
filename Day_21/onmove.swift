import SwiftUI

struct OnMoveExampleView: View {
    @State private var subjects = [
        "Swift", "Java", "Python"
    ]

    var body: some View {
        NavigationStack {
            List {
                ForEach(subjects, id: \.self) { subject in
                    Text(subject)
                }
                .onMove { source, destination in
                    subjects.move(
                        fromOffsets: source,
                        toOffset: destination
                    )
                }
            }
            .navigationTitle("Reorder Subjects")
            .toolbar {
                EditButton()
            }
        }
    }
}

#Preview {
    OnMoveExampleView()
}