//
//  RoomAddDateTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomAddDateTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var txtDate: UITextField!
    @IBOutlet weak var lblHeading: UILabel!
    var pickDateTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.lblHeading.text = "Date"~
        self.txtDate.placeholder = "dd/mm/yyyy"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomAddDateTVC.UiModel else { return }
        self.txtDate.text = uiModel.dateStr
        self.pickDateTapped = uiModel.pickDateTapped
    }
    @IBAction func selectRowTapped(_ sender: UIButton) {
        self.pickDateTapped?()
    }
}
extension RoomAddDateTVC {
    struct UiModel {
        let dateStr: String?
        var pickDateTapped : (() -> Void)?
    }
}
