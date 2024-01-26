//
//  RoomNameRateTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit
import Cosmos

class RoomNameRateTVC: UITableViewCell, CardTableViewCell {

    @IBOutlet weak var starVw: CosmosView!
    @IBOutlet weak var lblRoomName: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    var selectCompanyTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomNameRateTVC.UiModel else { return }
        
        self.lblRoomName.text = uiModel.roomName
        
        self.lblCompanyName.attributedText = NSAttributedString(string: uiModel.companyName ?? "", attributes:
                                                                    [.underlineStyle: NSUnderlineStyle.single.rawValue, .font: UIFont.SourceSansProBold(ofSize: 16)])
        self.starVw.rating = Double(uiModel.rateValue ?? 0.0)
        self.selectCompanyTapped = uiModel.selectCompanyTapped
    }
    @IBAction func rowSelected(_ sender: UIButton) {
        self.selectCompanyTapped?()
    }
}
extension RoomNameRateTVC {
    struct UiModel {
        let roomName: String?
        let companyName: String?
        let rateValue: Float?
        var selectCompanyTapped: (() -> Void)?
    }
}
