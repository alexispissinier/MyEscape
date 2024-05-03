//
//  TagCollectionViewCell.swift
//  MyEscape
//
//  Created by Kshitij on 04/08/23.
//

import UIKit

class TagCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var tagLabel: UILabel!
    @IBOutlet weak var bgView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        bgView.roundedCorner(radius: 8)
        bgView.borderWidth = 1
        bgView.borderColor = .hexStringToUIColor(hexStr: "979797")
    }
}
