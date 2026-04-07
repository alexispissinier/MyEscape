//
//  RoomNameRateTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit
import Cosmos

class RoomNameTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblRoomName: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomNameTVC.UiModel else { return }
        self.lblRoomName.text = uiModel.roomName
        self.lblRoomName.makeSelectable()
    }
    
    
}
extension RoomNameTVC {
    struct UiModel {
        let roomName: String?
    }
}
