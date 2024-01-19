//
//  CompanyListTVC.swift
//  MyEscape
//
//  Created by Kshitij on 19/01/24.
//

import UIKit

class CompanyListTVC: UITableViewCell, CardTableViewCell {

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
        
        
    }
}
extension CompanyListTVC {
    struct UiModel {
        let title: String?
        var selectRowTapped: (() -> Void)?
    }
}
