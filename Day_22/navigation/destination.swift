import SwiftUI

struct NavigationDestinationExampleView: View {
    let languages = ["Swift", "Java", "Python"]

    var body: some View {
        NavigationStack {
            List(languages, id: \.self) { language in
                NavigationLink(language, value: language)
            }
            .navigationTitle("Languages")
            .navigationDestination(for: String.self) { language in
                Text("Learning \(language)")
                    .navigationTitle(language)
            }
        }
    }
}

#Preview {
    NavigationDestinationExampleView()
}