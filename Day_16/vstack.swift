import SwiftUI

struct VStackExampleView: View {
    var body: some View {
        VStack {
            Text("Apple")
            Text("Mango")
            Text("Orange")
        }
    }
}

#Preview {
    VStackExampleView()
}