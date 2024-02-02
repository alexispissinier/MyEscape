//
//  RoomWinLoseTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomWinLoseTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var segmentWinLoose: UISegmentedControl!
    private var onWinLooseSelected: ((WinLooseEnum) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        segmentWinLoose.layer.shadowOffset = CGSize(width: 2, height: 2)
        segmentWinLoose.layer.shadowColor = UIColor.black.cgColor
        segmentWinLoose.layer.shadowOpacity = 0.3
        segmentWinLoose.layer.shadowRadius = 4
        segmentWinLoose.clipsToBounds = false
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomWinLoseTVC.UiModel else { return }
        
        self.onWinLooseSelected = uiModel.onWinLooseSelected
    }
    
    @IBAction func winLooseSwitched(_ sender: UISegmentedControl) {
        if segmentWinLoose.selectedSegmentIndex == 0 {
            self.onWinLooseSelected?(.win)
        } else {
            self.onWinLooseSelected?(.lose)
        }
    }
}
extension RoomWinLoseTVC {
    struct UiModel {
        var currentState: WinLooseEnum
        var onWinLooseSelected: ((WinLooseEnum) -> Void)?
    }
}

