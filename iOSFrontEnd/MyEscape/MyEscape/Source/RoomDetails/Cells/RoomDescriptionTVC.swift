//
//  RoomDescriptionTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomDescriptionTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblCaption: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomDescriptionTVC.UiModel else { return }
        self.lblTitle.text = uiModel.title ?? ""
        self.lblCaption.text = uiModel.detail ?? ""
        self.lblTitle.makeSelectable()
        self.lblCaption.makeSelectable()
    }
    
}
extension RoomDescriptionTVC {
    struct UiModel {
        var title: String?
        var detail: String?
        var onExpandTapped: (() -> Void)?
    }
}
