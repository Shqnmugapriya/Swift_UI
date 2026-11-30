import SwiftUI
import Foundation

struct Day27FileStorageView: View {
    @State private var note = ""
    @State private var message = ""

    private var fileURL: URL {
        URL.documentsDirectory
            .appendingPathComponent("day27-note.txt")
    }

    var body: some View {
        VStack(spacing: 16) {
            TextEditor(text: $note)
                .frame(height: 150)
                .border(.gray)

            Button("Save") {
                do {
                    try note.write(
                        to: fileURL,
                        atomically: true,
                        encoding: .utf8
                    )

                    message = "Saved"
                } catch {
                    message = error.localizedDescription
                }
            }

            Button("Load") {
                do {
                    note = try String(
                        contentsOf: fileURL,
                        encoding: .utf8
                    )

                    message = "Loaded"
                } catch {
                    message = error.localizedDescription
                }
            }

            Text(message)
        }
        .padding()
    }
}

#Preview {
    Day27FileStorageView()
}