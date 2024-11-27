//
//  RoomModifyDeleteTVC.swift
//  MyEscape
//
//  Created by Kshitij on 13/09/24.
//

import UIKit

class RoomModifyDeleteTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var deleteBtn: UIButton!
    
    var editTapped: (() -> Void)?
    var deleteTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.editBtn.setTitle("Modify"~, for: .normal)
        self.deleteBtn.setTitle("Delete"~, for: .normal)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func editTapped(_ sender: UIButton) {
        self.editTapped?()
    }
    @IBAction func deleteTapped(_ sender: UIButton) {
        self.deleteTapped?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomModifyDeleteTVC.UiModel else { return }
        
        self.editTapped = uiModel.editTapped
        self.deleteTapped = uiModel.deleteTapped
        
        
        if uiModel.isValid ?? false {
            self.editBtn.alpha = 1.0
            self.editBtn.isUserInteractionEnabled = true
        } else {
            self.editBtn.alpha = 0.5
            self.editBtn.isUserInteractionEnabled = false
        }
    }
}
extension RoomModifyDeleteTVC {
    struct UiModel {
        let isValid: Bool?
        var editTapped: (() -> Void)?
        var deleteTapped: (() -> Void)?
    }
}
