import SwiftUI

struct GeometryReaderExampleView: View {
    var body: some View {

        GeometryReader { geometry in

            VStack(spacing: 16) {

                Text("Width: \(Int(geometry.size.width)) pt")

                Text("Height: \(Int(geometry.size.height)) pt")

                RoundedRectangle(cornerRadius: 12)
                    .fill(.blue)
                    .frame(
                        width: geometry.size.width * 0.8,
                        height: 80
                    )
                    .overlay {
                        Text("80% of available width")
                            .foregroundStyle(.white)
                    }
            }
            .frame(maxWidth: .infinity,
                   maxHeight: .infinity)
        }
    }
}

#Preview {
    GeometryReaderExampleView()
}