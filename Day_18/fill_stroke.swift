import SwiftUI

struct FillStrokeExampleView: View {
    var body: some View {
        HStack(spacing: 20) {
            Circle()
                .fill(.blue)
                .frame(width: 80, height: 80)

            Circle()
                .stroke(.blue, lineWidth: 4)
                .frame(width: 80, height: 80)

            Circle()
                .fill(.blue.opacity(0.2))
                .overlay {
                    Circle()
                        .strokeBorder(.blue, lineWidth: 4)
                }
                .frame(width: 80, height: 80)
        }
        .padding()
    }
}

#Preview {
    FillStrokeExampleView()
}