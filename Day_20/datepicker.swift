import SwiftUI

struct DatePickerExampleView: View {
    @State private var selectedDate = Date()

    var body: some View {
        VStack(spacing: 20) {
            DatePicker("Select date",
                       selection: $selectedDate,
                       displayedComponents: .date)
                .datePickerStyle(.compact)

            Text(selectedDate.formatted(
                date: .long,
                time: .omitted
            ))
        }
        .padding()
    }
}

#Preview {
    DatePickerExampleView()
}