//
//  RoomAddCancelTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomAddCancelTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var submitBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    
    var submitTapped: (() -> Void)?
    var cancelTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.cancelBtn.borderWidth = 1
        self.cancelBtn.borderColor = .appRed
        
        self.submitBtn.setTitle("Enregistrer", for: .normal)
        self.cancelBtn.setTitle("Annuler", for: .normal)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func submitTapped(_ sender: UIButton) {
        self.submitTapped?()
    }
    @IBAction func cancelTapped(_ sender: UIButton) {
        self.cancelTapped?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomAddCancelTVC.UiModel else { return }
        
        self.submitTapped = uiModel.submitTapped
        self.cancelTapped = uiModel.cancelTapped
        
        
        if uiModel.isValid ?? false {
            self.submitBtn.alpha = 1.0
            self.submitBtn.isUserInteractionEnabled = true
        } else {
            self.submitBtn.alpha = 0.5
            self.submitBtn.isUserInteractionEnabled = false
        }
    }
}
extension RoomAddCancelTVC {
    struct UiModel {
        let isValid: Bool?
        var submitTapped: (() -> Void)?
        var cancelTapped: (() -> Void)?
    }
}
