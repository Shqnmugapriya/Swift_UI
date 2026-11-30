import SwiftUI

struct StudentStyledCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 14) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)

                VStack(alignment: .leading, spacing: 5) {
                    Text("Student Profile")
                        .font(.title2)
                        .bold()

                    Text("AI & Data Science")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }

            Divider()

            Label("SwiftUI Learner", systemImage: "swift")
                .font(.subheadline)
                .foregroundStyle(.orange)

            Button {
                print("Profile opened!")
            } label: {
                Text("View Profile")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
        }
        .padding(20)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(.blue.opacity(0.2), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 5)
        .padding()
    }
}

#Preview {
    StudentStyledCardView()
}