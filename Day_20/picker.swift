import SwiftUI

struct PickerExampleView: View {
    @State private var language = "Swift"

    let languages = ["Swift", "Java", "Python"]

    var body: some View {
        VStack(spacing: 20) {
            Picker("Language", selection: $language) {
                ForEach(languages, id: \.self) { item in
                    Text(item).tag(item)
                }
            }
            .pickerStyle(.segmented)

            Text("Selected: \(language)")
        }
        .padding()
    }
}

#Preview {
    PickerExampleView()
}