//
//  RoomUploadImageTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomUploadImageTVC: UITableViewCell , CardTableViewCell {
    @IBOutlet weak var imgView: UIImageView!
    private var onCameraTap: (() -> Void)?
    private var imageTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        if let uiModel = model as? UiModel {
            if let image = uiModel.selectedImage {
                imgView.image = image
            } else if let obj = uiModel.image {
                imgView.kf.setImage(with: URL(string: obj ))
                imgView.kf.indicatorType = .activity
            }
            self.onCameraTap = uiModel.onCameraTap
            self.imageTapped = uiModel.imageTapped
        }
    }
    
    @IBAction private func cameraTapped(_ sender: Any) {
        onCameraTap?()
    }
    @IBAction private func imageTapped(_ sender: Any) {
        imageTapped?()
    }
}

extension RoomUploadImageTVC {
    struct UiModel {
        let image: String?
        let selectedImage: UIImage?
        let onCameraTap: (() -> Void)?
        let imageTapped: (() -> Void)?

    }
}

