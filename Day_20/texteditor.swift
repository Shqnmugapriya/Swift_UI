import SwiftUI

struct TextEditorExampleView: View {
    @State private var feedback = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Write your feedback")
                .font(.headline)

            TextEditor(text: $feedback)
                .frame(height: 150)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(.gray, lineWidth: 1)
                }

            Text("Characters: \(feedback.count)")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    TextEditorExampleView()
}