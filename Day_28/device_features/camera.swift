import SwiftUI
import UIKit
import AVFoundation

struct Day28CameraPicker: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss
    @Binding var image: UIImage?

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIViewController(
        context: Context
    ) -> UIImagePickerController {
        let picker = UIImagePickerController()

        picker.sourceType = .camera
        picker.delegate = context.coordinator

        return picker
    }

    func updateUIViewController(
        _ controller: UIImagePickerController,
        context: Context
    ) { }

    final class Coordinator: NSObject,
        UIImagePickerControllerDelegate,
        UINavigationControllerDelegate {

        var parent: Day28CameraPicker

        init(parent: Day28CameraPicker) {
            self.parent = parent
        }

        func imagePickerController(
            _ picker: UIImagePickerController,
            didFinishPickingMediaWithInfo info:
                [UIImagePickerController.InfoKey: Any]
        ) {
            parent.image =
                info[.originalImage] as? UIImage

            parent.dismiss()
        }

        func imagePickerControllerDidCancel(
            _ picker: UIImagePickerController
        ) {
            parent.dismiss()
        }
    }
}

struct Day28CameraView: View {
    @State private var image: UIImage?
    @State private var showCamera = false
    @State private var message = ""

    var body: some View {
        VStack(spacing: 20) {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 250)
            }

            Button("Open Camera") {
                Task {
                    await openCamera()
                }
            }

            Text(message)
        }
        .fullScreenCover(isPresented: $showCamera) {
            Day28CameraPicker(image: $image)
                .ignoresSafeArea()
        }
    }

    @MainActor
    private func openCamera() async {
        guard UIImagePickerController
            .isSourceTypeAvailable(.camera)
        else {
            message = "Camera unavailable on this device"
            return
        }

        let granted = await AVCaptureDevice
            .requestAccess(for: .video)

        if granted {
            message = ""
            showCamera = true
        } else {
            message = "Camera permission denied. Check Settings."
        }
    }
}

#Preview {
    Day28CameraView()
}