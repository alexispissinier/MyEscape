//
//  RoomDetailCVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 12/01/24.
//

import UIKit

class RoomDetailCVC: UICollectionViewCell {

    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var lblSubTitle: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblType: UILabel!
    @IBOutlet weak var imgBg: UIImageView!
    @IBOutlet weak var vwBg: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        vwBg.cornerRadius = 14
        vwBg.clipsToBounds = true
    }

}
