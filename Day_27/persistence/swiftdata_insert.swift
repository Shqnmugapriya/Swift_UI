import SwiftUI
import SwiftData
import Foundation

struct Day27InsertView: View {
    @Environment(\.modelContext)
    private var context

    @Query(sort: \Day27Note.createdAt, order: .reverse)
    private var notes: [Day27Note]

    @State private var title = ""
    @State private var message = ""

    var body: some View {
        VStack {
            TextField("Title", text: $title)
                .textFieldStyle(.roundedBorder)

            Button("Insert") {
                let value = title.trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

                guard !value.isEmpty else { return }

                context.insert(
                    Day27Note(title: value)
                )

                do {
                    try context.save()
                    title = ""
                    message = "Saved"
                } catch {
                    context.rollback()
                    message = error.localizedDescription
                }
            }

            Text("Count: \(notes.count)")
            Text(message)
        }
        .padding()
    }
}

#Preview {
    Day27InsertView()
        .modelContainer(for: Day27Note.self)
}