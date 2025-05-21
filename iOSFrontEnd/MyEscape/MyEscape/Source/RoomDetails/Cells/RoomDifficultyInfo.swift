//
//  RoomDifficultyInfo.swift
//  MyEscape
//
//  Created by Kshitij on 27/02/24.
//

import UIKit

class RoomDifficultyInfo: UITableViewCell, CardTableViewCell {
    var tappedOnInfo: (() -> Void)?
    @IBOutlet weak var lblDifficulty: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnInfoClicked(_ sender: UIButton) {
        self.tappedOnInfo?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomDifficultyInfo.UiModel else { return }
        self.lblDifficulty.text = uiModel.strDifficulty ?? ""
    }
    
}
extension RoomDifficultyInfo {
    struct UiModel {
        var strDifficulty: String?
        var tappedOnInfo: (() -> Void)?
    }
}

