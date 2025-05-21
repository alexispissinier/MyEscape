//
//  RoomAddRateTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit
import Cosmos
class RoomAddRateTVC: UITableViewCell, CardTableViewCell {
    private var onStarValueChanged: ((Double) -> Void)?
    @IBOutlet weak var starView: CosmosView!
    @IBOutlet weak var lblHeading: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        starView.didFinishTouchingCosmos = { rating in
            self.onStarValueChanged?(rating)
        }
        self.lblHeading.text = "Your opinion"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomAddRateTVC.UiModel else { return }
        self.starView.rating = uiModel.starValue
        self.onStarValueChanged = uiModel.onStarValueChanged
    }
    
    
}
extension RoomAddRateTVC {
    struct UiModel {
        var starValue: Double
        var onStarValueChanged: ((Double) -> Void)?
    }
}
