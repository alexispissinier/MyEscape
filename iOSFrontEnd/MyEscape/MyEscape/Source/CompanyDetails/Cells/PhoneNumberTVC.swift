//
//  PhoneNumberTVC.swift
//  MyEscape
//
//  Created by Kshitij on 26/01/24.
//

import UIKit

class PhoneNumberTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblPhoneNumber: UILabel!
    var tappedOnPhoneNumber: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnPhoneNumberClicked(_ sender: UIButton) {
        self.tappedOnPhoneNumber?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? PhoneNumberTVC.UiModel else { return }
        self.lblPhoneNumber.text = uiModel.address
        self.lblPhoneNumber.addUnderline()
        self.tappedOnPhoneNumber = uiModel.tappedOnPhoneNumber
        self.lblPhoneNumber.makeSelectable()
    }
    
}
extension PhoneNumberTVC {
    struct UiModel {
        let address: String?
        
        var tappedOnPhoneNumber: (() -> Void)?
    }
}

