//
//  SearchItemTVC.swift
//  MyEscape
//
//  Created by Kshitij on 21/03/24.
//

import UIKit

class SearchItemTVC: UITableViewCell , CardTableViewCell {
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var btnSelect: UIButton!
    
    var onItemTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnSelectTapped(_ sender: UIButton) {
        self.onItemTapped?()
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? SearchItemTVC.UiModel else { return }
        self.lblTitle.text = uiModel.title ?? ""
        self.btnSelect.isSelected = uiModel.isSelected
        self.onItemTapped = uiModel.onItemTapped
    }
    
}
extension SearchItemTVC {
    struct UiModel {
        var title: String?
        var isSelected: Bool
        var onItemTapped: (() -> Void)?
    }
}
