//
//  RoomAddTimeTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class RoomAddTimeTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var txtTime: UITextField!
    @IBOutlet weak var lblHeading: UILabel!
    private var timeInMinsUpdated:((_ str: String?)->())?
    private var timeInMinsUpdatedFinished:((_ str: String?)->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.lblHeading.text = "Temps"~
        self.txtTime.placeholder = "Indiquez votre temps (min)"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func timeUpdated(_ sender: UITextField) {
        timeInMinsUpdated?(sender.text)
    }
    @IBAction func editingEnded(_ sender: UITextField) {
        timeInMinsUpdatedFinished?(sender.text)
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomAddTimeTVC.UiModel else { return }
        self.timeInMinsUpdated = uiModel.timeInMinsUpdated
        self.timeInMinsUpdatedFinished = uiModel.timeInMinsUpdatedFinished
        
        if let timeInMins = uiModel.timeInMins{
            self.txtTime.text = timeInMins
        }
    }
}
extension RoomAddTimeTVC{
    struct UiModel {
        let timeInMins: String?
        var timeInMinsUpdated:((_ str: String?)->())?
        var timeInMinsUpdatedFinished:((_ str: String?)->())?
    }
}

