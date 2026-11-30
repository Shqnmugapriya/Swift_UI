import SwiftUI

struct StepperExampleView: View {
    @State private var quantity = 1

    var body: some View {
        VStack(spacing: 20) {
            Stepper("Quantity: \(quantity)",
                    value: $quantity, in: 1...10)

            Text("Total: ₹\(quantity * 200)")
                .font(.title2)
        }
        .padding()
    }
}

#Preview {
    StepperExampleView()
}