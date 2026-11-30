import SwiftUI

struct Day28VoiceOverView: View {
    var body: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
                .accessibilityHidden(true)

            VStack(alignment: .leading) {
                Text("SwiftUI course")
                    .font(.headline)

                Text("Completed")
            }
        }
        .accessibilityElement(children: .combine)
        .padding()
    }
}

#Preview {
    Day28VoiceOverView()
}