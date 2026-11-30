import SwiftUI
import Foundation

struct SearchableExampleView: View {
    @State private var searchText = ""

    let languages = [
        "Swift", "Java", "Python", "C++", "JavaScript"
    ]

    var filteredLanguages: [String] {
        if searchText.isEmpty {
            return languages
        }

        return languages.filter {
            $0.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredLanguages, id: \.self) { language in
                Text(language)
            }
            .navigationTitle("Languages")
            .searchable(text: $searchText)
        }
    }
}

#Preview {
    SearchableExampleView()
}