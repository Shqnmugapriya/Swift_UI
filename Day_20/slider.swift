import SwiftUI

struct SliderExampleView: View {
    @State private var volume: Double = 50

    var body: some View {
        VStack(spacing: 20) {
            Text("Volume: \(Int(volume))%")
                .font(.title2)

            Slider(value: $volume, in: 0...100, step: 1)
                .tint(.blue)
        }
        .padding()
    }
}

#Preview {
    SliderExampleView()
}