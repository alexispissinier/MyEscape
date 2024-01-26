//
//  AddressTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class AddressTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblAddress: UILabel!
    var tappedOnAddress: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func btnAddressClicked(_ sender: UIButton) {
        self.tappedOnAddress?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? AddressTVC.UiModel else { return }
        self.lblAddress.text = uiModel.address
        self.tappedOnAddress = uiModel.tappedOnAddress
    }
    
}
extension AddressTVC {
    struct UiModel {
        let address: String?
        
        var tappedOnAddress: (() -> Void)?
    }
}

