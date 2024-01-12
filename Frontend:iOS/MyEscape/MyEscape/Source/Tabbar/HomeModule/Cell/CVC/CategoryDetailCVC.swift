//
//  CategoryDetailCVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 12/01/24.
//

import UIKit

class CategoryDetailCVC: UICollectionViewCell {

    @IBOutlet weak var vwBgColor: UIView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var imgCat: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        vwBgColor.cornerRadius = 8
    }

}
