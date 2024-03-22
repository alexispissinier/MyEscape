//
//  SearchHeadingTVC.swift
//  MyEscape
//
//  Created by Kshitij on 20/03/24.
//

import UIKit

class SearchHeadingTVC: UITableViewCell, CardTableViewCell {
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
        guard let uiModel = model as? SearchHeadingTVC.UiModel else { return }
        self.lblTitle.text = uiModel.title ?? ""
    }
    
}
extension SearchHeadingTVC {
    struct UiModel {
        var title: String?
    }
}
