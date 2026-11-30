import SwiftUI

struct Day24MatchedGeometryView: View {
    @Namespace private var namespace
    @State private var expanded = false

    var body: some View {
        VStack(spacing: 20) {
            if expanded {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.indigo)
                    .matchedGeometryEffect(
                        id: "card", in: namespace
                    )
                    .frame(width: 260, height: 160)
            } else {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.indigo)
                    .matchedGeometryEffect(
                        id: "card", in: namespace
                    )
                    .frame(width: 90, height: 90)
            }

            Button("Change size") {
                withAnimation(.spring()) {
                    expanded.toggle()
                }
            }
        }
    }
}

#Preview {
    Day24MatchedGeometryView()
}