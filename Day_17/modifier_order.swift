import SwiftUI

struct ModifierOrderExampleView: View {
    var body: some View {
        VStack(spacing: 25) {
            Text("Padding First")
                .padding(20)
                .background(.yellow)
                .foregroundStyle(.black)

            Text("Background First")
                .background(.yellow)
                .foregroundStyle(.black)
                .padding(20)
        }
    }
}

#Preview {
    ModifierOrderExampleView()
}