import SwiftUI

struct CircleExampleView: View {
    var body: some View {
        VStack(spacing: 20) {
            Circle()
                .fill(.pink)
                .frame(width: 100, height: 100)

            Circle()
                .fill(.blue)
                .frame(width: 100, height: 100)
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: 45))
                        .foregroundStyle(.white)
                }
        }
        .padding()
    }
}

#Preview {
    CircleExampleView()
}