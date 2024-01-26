//
//  CompanyDetailTopTVC.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import UIKit

class CompanyDetailTopTVC: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? CompanyDetailTopTVC.UiModel else { return }
        
        
    }
}
extension CompanyDetailTopTVC {
    struct UiModel {
        let title: String?
        var selectRowTapped: (() -> Void)?
    }
}

