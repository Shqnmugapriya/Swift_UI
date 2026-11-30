import SwiftUI
import PhotosUI
import UIKit

struct Day28PhotoPickerView: View {
    @State private var selection: PhotosPickerItem?
    @State private var image: UIImage?
    @State private var message = ""

    var body: some View {
        VStack(spacing: 20) {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 250)
            }

            PhotosPicker(
                "Choose Photo",
                selection: $selection,
                matching: .images
            )

            Text(message)
        }
        .padding()
        .task(id: selection) {
            guard let selection else { return }

            do {
                let data = try await selection
                    .loadTransferable(type: Data.self)

                try Task.checkCancellation()

                image = data.flatMap {
                    UIImage(data: $0)
                }

                message = image == nil
                    ? "Unable to decode image" : ""

            } catch {
                if !Task.isCancelled {
                    message = "Unable to load image"
                }
            }
        }
    }
}

#Preview {
    Day28PhotoPickerView()
}