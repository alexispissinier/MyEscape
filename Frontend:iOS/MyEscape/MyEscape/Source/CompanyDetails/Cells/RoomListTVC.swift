//
//  RoomListTVC.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import UIKit
import Cosmos

class RoomListTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var imgMain: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblCompany: UILabel!
    @IBOutlet weak var lblTheme: UILabel!
    @IBOutlet weak var lblDifficult: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var starView: CosmosView!
    var selectRowTapped: (() -> Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomListTVC.UiModel else { return }
        
        self.lblTheme.text = uiModel.theme
        self.imgMain.kf.setImage(with: URL(string: uiModel.imgUrl ?? "" ))
        self.lblTitle.text = uiModel.title
        self.lblDistance.text = uiModel.distance
        self.lblDifficult.text = uiModel.difficulty
        self.lblReview.text = uiModel.review
        self.lblCompany.text = uiModel.companyName
        self.starView.rating = Double(uiModel.reviewValue ?? 0.0)
        
        self.selectRowTapped = uiModel.selectRowTapped
    }
    @IBAction func selectRowTapped(_ sender: UIButton) {
        self.selectRowTapped?()
    }
}
extension RoomListTVC {
    struct UiModel {
        let title: String?
        let theme: String?
        let difficulty: String?
        let distance: String?
        let imgUrl: String?
        let review: String?
        let companyName: String?
        let reviewValue: Float?
        var selectRowTapped: (() -> Void)?
    }
}
