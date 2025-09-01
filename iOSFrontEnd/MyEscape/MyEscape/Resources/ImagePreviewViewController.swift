import UIKit
import MobileCoreServices
import AVFoundation
import Kingfisher

class ImagePreviewViewController: UIViewController, UIScrollViewDelegate {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var imgPreview: UIImageView!

    var pickedImg: UIImage?
    var pickedImgServerURL: URL?
    var strCaption = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        configureScrollView()
        configure()
    }

    func configureScrollView() {
        scrollView.delegate = self
        scrollView.minimumZoomScale = 1.0
        scrollView.maximumZoomScale = 4.0
        scrollView.zoomScale = 1.0
    }

    func configure() {
        if pickedImg != nil || pickedImgServerURL != nil {
            self.imgPreview.isHidden = false
            if let url = pickedImgServerURL, pickedImg == nil {
                imgPreview.kf.indicatorType = .activity
                imgPreview.kf.setImage(with: url)
            } else if let image = pickedImg {
                imgPreview.image = image
            }
        }
    }

    @IBAction func btnCloseTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: false)
    }

    // MARK: - UIScrollViewDelegate
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imgPreview
    }
}
