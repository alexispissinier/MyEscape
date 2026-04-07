//
//  MailTVC.swift
//  MyEscape
//
//  Created by Kshitij on 26/01/24.
//

import UIKit

class MailTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblMail: UILabel!
    var tappedOnMail: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnMailClicked(_ sender: UIButton) {
        self.tappedOnMail?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? MailTVC.UiModel else { return }
        self.lblMail.text = uiModel.mailAddress
        self.tappedOnMail = uiModel.tappedOnMail
        self.lblMail.makeSelectable()
    }
    
}
extension MailTVC {
    struct UiModel {
        let mailAddress: String?
        
        var tappedOnMail: (() -> Void)?
    }
}

