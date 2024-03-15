//
//  RoomRatingTVC.swift
//  MyEscape
//
//  Created by Kshitij on 27/02/24.
//

import UIKit
import Cosmos

class RoomRatingTVC: UITableViewCell, CardTableViewCell {
    var tappedOnReview: (() -> Void)?
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var starView: CosmosView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnRatingClicked(_ sender: UIButton) {
        self.tappedOnReview?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomRatingTVC.UiModel else { return }
        self.tappedOnReview = uiModel.tappedOnReview
        self.lblReview.text = uiModel.strReviews
        self.starView.rating = Double(uiModel.reviewValue ?? 0.0)
    }
    
}
extension RoomRatingTVC {
    struct UiModel {
        var strReviews: String?
        let reviewValue: Float?
        var tappedOnReview: (() -> Void)?
    }
}

