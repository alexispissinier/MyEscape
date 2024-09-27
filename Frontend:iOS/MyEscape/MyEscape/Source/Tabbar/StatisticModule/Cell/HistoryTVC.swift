//
//  HistoryTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/13/24.
//

import UIKit

class HistoryTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet private weak var imgResult: UIImageView!
    @IBOutlet private weak var viewResult: UIView!
    @IBOutlet private weak var lblGameName: UILabel!
    @IBOutlet private weak var lblCompanyName: UILabel!
    @IBOutlet private weak var lblDate: UILabel!
    @IBOutlet private weak var lblAddress: UILabel!
    var historyTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? HistoryTVC.UiModel else { return }
        if uiModel.isLoss{
            imgResult.image = UIImage(named: "lossIcon")
            viewResult.backgroundColor = UIColor.appRed
        }else{
            imgResult.image = UIImage(named: "winIcon")
            viewResult.backgroundColor = UIColor.hexStringToUIColor(hexStr: "2F6926")
        }
        lblCompanyName.text = uiModel.companyName
        lblGameName.text = uiModel.gameName
        lblDate.text = uiModel.gameDate
        lblAddress.text = uiModel.address
    
    }
    @IBAction func selectRowTapped(_ sender: UIButton) {
        self.historyTapped?()
    }
}
extension HistoryTVC {
    struct UiModel {
        var isLoss: Bool
        var companyName: String
        var gameName: String
        var gameDate: String
        var address: String
        var historyTapped : (() -> Void)?

    }
}
