//
//  RoomReserveTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomReserveTVC: UITableViewCell, CardTableViewCell {
    var tappedOnReserve: (() -> Void)?
    var tappedOnAddToPlayed: (() -> Void)?
    @IBOutlet weak var btnReserve: UIButton!
    @IBOutlet weak var btnAddPart: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomReserveTVC.UiModel else { return }
        self.tappedOnReserve = uiModel.tappedOnReserve
        self.tappedOnAddToPlayed = uiModel.tappedOnAddToPlayed
        self.btnReserve.setTitle("Reserve"~, for: .normal)
        self.btnAddPart.setTitle("Add the part"~, for: .normal)
    }
    
    @IBAction func btnReserveClicked(_ sender: UIButton) {
        self.tappedOnReserve?()
    }
    @IBAction func btnAddPartPressed(_ sender: UIButton) {
        self.tappedOnAddToPlayed?()
    }
    
}
extension RoomReserveTVC {
    struct UiModel {
        var tappedOnReserve: (() -> Void)?
        var tappedOnAddToPlayed: (() -> Void)?
    }
}

