//
//  RoomDifficultyInfo.swift
//  MyEscape
//
//  Created by Kshitij on 27/02/24.
//

import UIKit

class RoomClosedTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblClose: UILabel!
    @IBOutlet weak var vwClose: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomClosedTVC.UiModel else { return }
        self.lblClose.text = (uiModel.strTitle ?? "")~//"Room closed"~
        self.vwClose.borderWidth = 1
        self.vwClose.borderColor = .hexStringToUIColor(hexStr: "E22323")
    }
    
}
extension RoomClosedTVC {
    struct UiModel {
        var strTitle : String?
    }
}

