import UIKit
import MobileCoreServices

class ImagePicker: NSObject {
    private let completion: ((UIImage) -> Void)?
    private weak var onController: UIViewController?
    public var lastSelectedImage: UIImage?

    init(onController: UIViewController, completion: ((UIImage) -> Void)?) {
        self.onController = onController
        self.completion = completion
    }

    func openImagePicker() {
        guard let onController = onController else { return }
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        alertController.addAction(.init(
            title: "Take photo"~, style: .default,
            handler: { [weak self] _ in
                self?.openCamera()
            }
        ))
        alertController.addAction(.init(
            title: "Photo Library"~, style: .default,
            handler: { [weak self] _ in
                self?.openPhotoGallery()
            }
        ))
        alertController.addAction(.init(title: "Cancel"~, style: .cancel))
        alertController.popoverPresentationController?.sourceView = onController.view
        onController.present(alertController, animated: true)
    }

    private func openCamera() {
        guard let onController = onController else { return }
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            return
        }
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.mediaTypes = ["public.image"]
        picker.delegate = self
        onController.present(picker, animated: true, completion: nil)
    }

    private func openPhotoGallery() {
        guard let onController = onController else { return }
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.mediaTypes = ["public.image"]
        picker.delegate = self
        onController.present(picker, animated: true, completion: nil)
    }
}

extension ImagePicker: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        if picker.sourceType == .camera { picker.stopVideoCapture() }
        guard let image = info[.originalImage] as? UIImage else { return }
        let selectecImage = image.fixOrientation()
        lastSelectedImage = selectecImage
        completion?(selectecImage)
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}

// Add Below permission into PList
//<key>NSCameraUsageDescription</key>
//<string>This app wants to take pictures.</string>
//<key>NSPhotoLibraryUsageDescription</key>
//<string>This app wants to use your photos.</string>
