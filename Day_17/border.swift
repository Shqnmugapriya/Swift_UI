import SwiftUI

struct BorderExampleView: View {
    var body: some View {
        VStack(spacing: 25) {
            Text("Basic Border")
                .padding()
                .border(.blue, width: 2)

            Text("Rounded Border")
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(.green, lineWidth: 2)
                }
        }
    }
}

#Preview {
    BorderExampleView()
}