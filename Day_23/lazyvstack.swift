import SwiftUI

struct LazyVStackExampleView: View {
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(1...1000, id: \.self) { number in
                    HStack {
                        Image(systemName: "doc.text")
                            .foregroundStyle(.blue)

                        Text("Document \(number)")

                        Spacer()
                    }
                    .padding()
                    .background(.blue.opacity(0.08))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 10)
                    )
                }
            }
            .padding()
        }
    }
}

#Preview {
    LazyVStackExampleView()
}