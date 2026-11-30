import SwiftUI

struct DynamicListExampleView: View {
    let languages = ["Swift", "Java", "Python", "C++"]

    var body: some View {
        List(languages, id: \.self) { language in
            Text(language)
        }
    }
}

#Preview {
    DynamicListExampleView()
}