//
//  HeaderTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class HeaderTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblTitle: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? HeaderTVC.UiModel else { return }
        self.lblTitle.text = uiModel.title ?? ""
    }
    
}
extension HeaderTVC {
    struct UiModel {
        var title: String?
    }
}
