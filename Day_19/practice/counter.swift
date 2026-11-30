import SwiftUI

struct CounterPracticeView: View {

    @State private var count = 0

    var body: some View {
        VStack(spacing: 25) {

            Text("Counter App")
                .font(.title)
                .bold()

            Text("\(count)")
                .font(.system(size: 64, weight: .bold))

            HStack(spacing: 20) {

                Button {
                    count -= 1
                } label: {
                    Image(systemName: "minus")
                }
                .disabled(count == 0)

                Button("Reset") {
                    count = 0
                }

                Button {
                    count += 1
                } label: {
                    Image(systemName: "plus")
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    CounterPracticeView()
}