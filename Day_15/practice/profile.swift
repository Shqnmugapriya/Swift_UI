import SwiftUI

struct ProfileView: View {

    let name = "Priya"
    let course = "AI & Data Science"

    var body: some View {
        VStack(spacing: 15) {

            Image(systemName: "person.circle.fill")
                .font(.system(size: 100))
                .foregroundStyle(.blue)

            Text(name)
                .font(.title)
                .bold()

            Text(course)
                .foregroundStyle(.secondary)

            Label("SwiftUI Learner", systemImage: "swift")
                .foregroundStyle(.orange)

            Button("View Profile") {
                print("Profile button clicked!")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ProfileView()
}