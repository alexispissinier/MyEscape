//
//  RoomTagsCVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomTagsCVC: UICollectionViewCell, CardCollectionViewCell {    
    @IBOutlet weak var lblTag: UILabel!
    @IBOutlet weak var vwBg: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func setup(with model: Any?) {
        guard let uiModel = model as? RoomTagsCVC.UiModel else { return }
        self.lblTag.text = uiModel.title ?? ""
        self.vwBg.backgroundColor = uiModel.color
    }
}
extension RoomTagsCVC {
    struct UiModel {
        var title: String?
        var color: UIColor?
        var onExpandTapped: (() -> Void)?
    }
}
