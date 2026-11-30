import SwiftUI

struct AlignmentExampleView: View {
    var body: some View {
        VStack(spacing: 25) {

            VStack(alignment: .leading) {
                Text("Name: Priya")
                Text("Course: AI & Data Science")
            }

            VStack(alignment: .trailing) {
                Text("Name: Priya")
                Text("Course: AI & Data Science")
            }

            HStack(alignment: .top) {
                Text("SwiftUI")
                    .font(.largeTitle)

                Text("Learner")
            }
        }
        .padding()
    }
}

#Preview {
    AlignmentExampleView()
}