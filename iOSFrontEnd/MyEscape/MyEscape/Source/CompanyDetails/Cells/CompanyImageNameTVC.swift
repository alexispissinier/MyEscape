//
//  CompanyDetailTopTVC.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import UIKit
import Cosmos
import GoogleMaps
import Kingfisher

class CompanyImageNameTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var imgCompany: UIImageView!
    @IBOutlet weak var lblCompanyName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? CompanyImageNameTVC.UiModel else { return }
        self.lblCompanyName.text = uiModel.companyName
        self.imgCompany.kf.setImage(with: URL(string: uiModel.imgUrl ?? "" ))
        self.lblCompanyName.makeSelectable()
    }
    
}
extension CompanyImageNameTVC {
    struct UiModel {
        let imgUrl: String?
        let companyName: String?
    }
}

