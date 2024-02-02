//
//  RoomAddCancelTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomAddCancelTVC: UITableViewCell, CardTableViewCell {
    var submitTapped: (() -> Void)?
    var cancelTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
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
    }
}
extension RoomAddCancelTVC {
    struct UiModel {
        let isValid: Bool?
        var submitTapped: (() -> Void)?
        var cancelTapped: (() -> Void)?
    }
}
