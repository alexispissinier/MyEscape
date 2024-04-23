//
//  CompanyListTVC.swift
//  MyEscape
//
//  Created by Kshitij on 19/01/24.
//

import UIKit

class CompanyListTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var imgMain: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblCompany: UILabel!
    @IBOutlet weak var lblTheme: UILabel!
    @IBOutlet weak var lblDifficult: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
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
        guard let uiModel = model as? CompanyListTVC.UiModel else { return }
        
        self.selectRowTapped = uiModel.selectRowTapped
        self.lblTitle.text = uiModel.title
        self.lblCompany.text = uiModel.companyName
        self.imgMain.kf.setImage(with: URL(string: uiModel.imgUrl ?? "" ))
        self.lblTheme.text = uiModel.theme
        self.lblDifficult.text = uiModel.difficult
        self.lblDistance.text = uiModel.distance
    }
    @IBAction func rowSelected(_ sender: UIButton) {
        self.selectRowTapped?()
    }
}
extension CompanyListTVC {
    struct UiModel {
        let title: String?
        let companyName: String?
        let theme: String?
        let difficult: String?
        let distance: String?
        let imgUrl: String?
        var selectRowTapped: (() -> Void)?
    }
}
