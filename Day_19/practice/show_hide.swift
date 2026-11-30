import SwiftUI

struct ShowHidePracticeView: View {

    @State private var showDetails = false

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {

            Label("Student Profile",
                  systemImage: "person.circle.fill")
                .font(.title2)
                .bold()

            if showDetails {

                Divider()

                Text("Name: Priya")

                Text("Course: AI & Data Science")

                Text("Learning: SwiftUI")
            }

            Button(showDetails
                   ? "Hide Details"
                   : "Show Details") {

                showDetails.toggle()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color.blue.opacity(0.08),
            in: RoundedRectangle(cornerRadius: 16)
        )
        .padding()
    }
}

#Preview {
    ShowHidePracticeView()
}