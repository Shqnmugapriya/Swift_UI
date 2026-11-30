import SwiftUI

struct Day28ShareView: View {
    var body: some View {
        ShareLink(item: "I am learning SwiftUI!") {
            Label(
                "Share progress",
                systemImage: "square.and.arrow.up"
            )
        }
    }
}

#Preview {
    Day28ShareView()
}