import SwiftUI

struct Day25InfoCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(color)
                .frame(width: 50, height: 50)
                .background(
                    color.opacity(0.15),
                    in: RoundedRectangle(cornerRadius: 12)
                )

            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)

                Text(subtitle)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(
            Color.gray.opacity(0.08),
            in: RoundedRectangle(cornerRadius: 15)
        )
    }
}

struct Day25CardExample: View {
    var body: some View {
        VStack(spacing: 15) {
            Day25InfoCard(
                title: "Swift",
                subtitle: "Programming Language",
                icon: "swift",
                color: .orange
            )

            Day25InfoCard(
                title: "Database",
                subtitle: "Data Management",
                icon: "server.rack",
                color: .blue
            )
        }
        .padding()
    }
}

#Preview {
    Day25CardExample()
}