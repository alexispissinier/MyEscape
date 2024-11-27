//
//  AddRoomNameTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class AddRoomNameTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var lblHeading: UILabel!
    
    var pickRoomTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.lblHeading.text = "Room"~
        self.txtName.placeholder = "Rechercher une salle"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? AddRoomNameTVC.UiModel else { return }
        
        self.txtName.text = uiModel.name
        self.pickRoomTapped = uiModel.pickRoomTapped
    }
    @IBAction func selectRowTapped(_ sender: UIButton) {
        self.pickRoomTapped?()
    }
}
extension AddRoomNameTVC {
    struct UiModel {
        var name: String?
        var pickRoomTapped : (() -> Void)?
    }
}

