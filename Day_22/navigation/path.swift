import SwiftUI

struct NavigationPathExampleView: View {
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            Button("Open Screen 1") {
                path.append(1)
            }
            .navigationTitle("Home")
            .navigationDestination(for: Int.self) { number in
                VStack(spacing: 20) {
                    Text("Screen \(number)")

                    Button("Next Screen") {
                        path.append(number + 1)
                    }

                    Button("Back to Home") {
                        path = NavigationPath()
                    }
                }
                .navigationTitle("Screen \(number)")
            }
        }
    }
}

#Preview {
    NavigationPathExampleView()
}