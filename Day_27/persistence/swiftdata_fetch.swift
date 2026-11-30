import SwiftUI
import SwiftData

struct Day27FetchView: View {
    @Query(
        sort: \Day27Note.createdAt,
        order: .reverse
    )
    private var notes: [Day27Note]

    var body: some View {
        List(notes) { note in
            Text(note.title)
        }
    }
}

#Preview {
    Day27FetchView()
        .modelContainer(for: Day27Note.self)
}