//
//  RoomDetailCVC.swift
//  MyEscape
//
//  Created by Kshitij on 12/01/24.
//

import UIKit

class RoomDetailCVC: UICollectionViewCell {

    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var lblSubTitle: UILabel!
    @IBOutlet weak var lblDistance: UILabel!
    @IBOutlet weak var lblType: UILabel!
    @IBOutlet weak var imgBg: UIImageView!
    @IBOutlet weak var vwBg: UIView!
    @IBOutlet weak var themeBg: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        vwBg.cornerRadius = 14
        vwBg.clipsToBounds = true
    }

}
