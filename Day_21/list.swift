import SwiftUI

struct ListExampleView: View {
    var body: some View {
        List {
            Text("Swift")
            Text("Java")
            Text("Python")
            Text("C++")
        }
    }
}

#Preview {
    ListExampleView()
}