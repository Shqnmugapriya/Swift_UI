import SwiftUI

struct ForEachExampleView: View {
    let subjects = ["Swift", "DBMS", "Networking"]

    var body: some View {
        VStack(spacing: 15) {
            ForEach(subjects, id: \.self) { subject in
                Text(subject)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue.opacity(0.1))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 10)
                    )
            }
        }
        .padding()
    }
}

#Preview {
    ForEachExampleView()
}