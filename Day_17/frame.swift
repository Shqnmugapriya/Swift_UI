import SwiftUI

struct FrameExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Fixed Frame")
                .frame(width: 200, height: 60)
                .background(.blue.opacity(0.2))

            Text("Full Width")
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(.green.opacity(0.2))

            Text("Leading Alignment")
                .frame(width: 250, height: 60,
                       alignment: .leading)
                .background(.orange.opacity(0.2))
        }
        .padding()
    }
}

#Preview {
    FrameExampleView()
}