//
//  AddGuestTVC.swift
//  MyEscape
//
//  Created by Kshitij on 04/07/24.
//

import UIKit

class AddGuestTVC: UITableViewCell, CardTableViewCell, UITextFieldDelegate {
    @IBOutlet weak var btnAdd: UIButton!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var lblHeading: UILabel!
    private var addNamePressed:((_ str: String?)->())?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.lblHeading.text = "Teammate(s)"~
        self.txtName.placeholder = "Teammate Name"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func nameUpdated(_ sender: UITextField) {
        self.designAddButton()
    }
    
    func designAddButton() {
        if (self.txtName.text?.count ?? 0) > 2 {
            self.btnAdd.alpha = 1.0
            self.btnAdd.isUserInteractionEnabled = true
        } else {
            self.btnAdd.alpha = 0.5
            self.btnAdd.isUserInteractionEnabled = false
        }
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? AddGuestTVC.UiModel else { return }
        
        self.addNamePressed = uiModel.addNamePressed
        self.designAddButton()
    }
    
    @IBAction func addPressed(_ sender: UIButton) {
        self.addNamePressed?(self.txtName.text)
        self.txtName.text = ""
    }
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        return true
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if (self.txtName.text?.count ?? 0) > 2 {
            self.addNamePressed?(self.txtName.text)
            self.txtName.text = ""
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    //call any function
                self.txtName.becomeFirstResponder()
             }
        }
        return false
    }
}
extension AddGuestTVC {
    struct UiModel {
        var addNamePressed:((_ str: String?)->())?
    }
}

