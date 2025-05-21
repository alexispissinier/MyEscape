//
//  GuestDetailTVC.swift
//  MyEscape
//
//  Created by Kshitij on 04/07/24.
//

import UIKit

class GuestDetailTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var btnCross: UIButton!
    @IBOutlet weak var lblName: UILabel!
    private var addCrossPressed:(()->())?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setup(with model: Any?) {
        guard let uiModel = model as? GuestDetailTVC.UiModel else { return }
        self.lblName.text = uiModel.strName
        self.addCrossPressed = uiModel.addCrossPressed
    }
    
    @IBAction func crossPressed(_ sender: UIButton) {
        self.addCrossPressed?()
        
    }
}
extension GuestDetailTVC {
    struct UiModel {
        let strName: String?
        var addCrossPressed:(()->())?
    }
}


