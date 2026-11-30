import SwiftUI

struct HStackExampleView: View {
    var body: some View {
        HStack {
            Text("Apple")
            Text("Mango")
            Text("Orange")
        }
    }
}

#Preview {
    HStackExampleView()
}