import SwiftUI

struct PopoverExampleView: View {
    @State private var showPopover = false

    var body: some View {
        Button("More Info") {
            showPopover = true
        }
        .popover(isPresented: $showPopover) {
            VStack(spacing: 15) {
                Text("Additional information")

                Button("Close") {
                    showPopover = false
                }
            }
            .padding(30)
            .presentationCompactAdaptation(.popover)
        }
    }
}

#Preview {
    PopoverExampleView()
}