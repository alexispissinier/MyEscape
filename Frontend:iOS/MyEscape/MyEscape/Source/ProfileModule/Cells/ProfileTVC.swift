//
//  ProfileTVC.swift
//  MyEscape
//
//  Created by Kshitij on 1/19/24.
//

import UIKit

class ProfileTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    
    var selectRowTapped: (() -> Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func btnSelectRowPressed(_ sender: UIButton) {
        self.selectRowTapped?()
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? ProfileTVC.UiModel else { return }
        self.selectRowTapped = uiModel.selectRowTapped
        self.lbltitle.text = uiModel.title
        self.imgIcon.image = UIImage(named: uiModel.img)
    }
}
extension ProfileTVC {
    struct UiModel {
        let title: String
        let img: String
        var selectRowTapped: (() -> Void)?
    }
}
