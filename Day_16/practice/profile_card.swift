import SwiftUI

struct ProfileCardView: View {
    var body: some View {
        VStack(spacing: 20) {

            HStack(spacing: 15) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)

                VStack(alignment: .leading, spacing: 5) {
                    Text("Priya")
                        .font(.title2)
                        .bold()

                    Text("AI & Data Science")
                        .foregroundStyle(.secondary)

                    Text("SwiftUI Learner")
                        .foregroundStyle(.orange)
                }

                Spacer()
            }

            Divider()

            HStack {
                Label("Swift", systemImage: "swift")

                Spacer()

                Label("Developer", systemImage: "laptopcomputer")
            }
        }
        .padding(20)
        .background(.blue.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding()
    }
}

#Preview {
    ProfileCardView()
}