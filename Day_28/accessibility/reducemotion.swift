import SwiftUI

struct Day28ReduceMotionView: View {

    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @State private var expanded = false

    var body: some View {
        VStack(spacing: 30) {
            RoundedRectangle(cornerRadius: 12)
                .fill(.blue)
                .frame(
                    width: expanded ? 200 : 100,
                    height: 80
                )

            Button("Change size") {
                withAnimation(
                    reduceMotion ? nil : .spring()
                ) {
                    expanded.toggle()
                }
            }
        }
    }
}

#Preview {
    Day28ReduceMotionView()
}