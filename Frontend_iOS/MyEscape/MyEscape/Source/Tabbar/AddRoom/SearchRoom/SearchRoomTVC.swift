//
//  SearchRoomTVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 16/08/24.
//

import UIKit
import CommonData

class SearchRoomTVC: UITableViewCell {
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblCompany: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupWith(room: Value) {
        lblTitle.text = room.roomName
        lblCompany.text = room.companyName
    }
    
}
