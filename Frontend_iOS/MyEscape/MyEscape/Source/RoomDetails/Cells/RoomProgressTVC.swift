//
//  RoomProgressTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomProgressTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblProgressTitle: UILabel!
    @IBOutlet weak var lblProgressValue: UILabel!
    @IBOutlet weak var progressVw: UIProgressView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomProgressTVC.UiModel else { return }
        self.lblProgressTitle.text = uiModel.titleProgress ?? ""
        self.progressVw.progress = uiModel.progress ?? 0.0
        self.lblProgressValue.text = String(format: "%.0f%%", ((uiModel.progress ?? 0.0)*100))
    }
    
}
extension RoomProgressTVC {
    struct UiModel {
        let titleProgress: String?
        let progress: Float?
    }
}

