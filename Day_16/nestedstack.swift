import SwiftUI

struct NestedStackExampleView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 50))

                VStack(alignment: .leading) {
                    Text("Priya")
                        .font(.headline)

                    Text("SwiftUI Learner")
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }

            Divider()

            HStack {
                Label("Home", systemImage: "house")

                Spacer()

                Label("Settings", systemImage: "gearshape")
            }
        }
        .padding()
    }
}

#Preview {
    NestedStackExampleView()
}