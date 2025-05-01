//
//  RoomWinLoseTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomWinLoseTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var winBtn: UIButton!
    @IBOutlet weak var looseBtn: UIButton!
    @IBOutlet weak var lblHeading: UILabel!
    var currentState : WinLooseEnum = .win
    private var onWinLooseSelected: ((WinLooseEnum) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.winBtn.borderWidth = 1
        self.winBtn.borderColor = .appRed
        
        self.looseBtn.borderWidth = 1
        self.looseBtn.borderColor = .appRed
        
        self.lblHeading.text = "Escape Game successful?"~
        self.winBtn.setTitle("Yes"~, for: .normal)
        self.looseBtn.setTitle("No"~, for: .normal)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomWinLoseTVC.UiModel else { return }
        
        self.onWinLooseSelected = uiModel.onWinLooseSelected
        self.currentState = uiModel.currentState
        self.designButtons()
    }
    
    func designButtons() {
        if self.currentState == .win {
            self.winBtn.backgroundColor = .appRed
            self.looseBtn.backgroundColor = .white
            self.winBtn.setTitleColor(.white, for: .normal)
            self.looseBtn.setTitleColor(.appRed, for: .normal)
        } else {
            self.winBtn.backgroundColor = .white
            self.looseBtn.backgroundColor = .appRed
            self.winBtn.setTitleColor(.appRed, for: .normal)
            self.looseBtn.setTitleColor(.white, for: .normal)
        }
    }
    
    @IBAction func winSelected(_ sender: UIButton) {
        self.onWinLooseSelected?(.win)
        self.currentState = .win
        //self.designButtons()
    }
    @IBAction func looseSelected(_ sender: UIButton) {
        self.onWinLooseSelected?(.lost)
        self.currentState = .lost
        //self.designButtons()
    }
}
extension RoomWinLoseTVC {
    struct UiModel {
        var currentState: WinLooseEnum
        var onWinLooseSelected: ((WinLooseEnum) -> Void)?
    }
}

