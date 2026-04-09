//
//  RoomPhotoTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomPhotoTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lblTheme: UILabel!
    @IBOutlet weak var lblDifficulty: UILabel!
    @IBOutlet weak var imgMain: UIImageView!
    @IBOutlet weak var btnFavourite: UIButton!
    
    var tappedOnFavourite: (() -> Void)?
    private var playedBadge: PlayedIndicatorBadge?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        playedBadge?.removeFromSuperview()
        playedBadge = nil
    }
    
    @IBAction func btnFavouriteClicked(_ sender: UIButton) {
        self.tappedOnFavourite?()
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomPhotoTVC.UiModel else { return }
        self.lblTheme.text = uiModel.arrTheme?.joined(separator: " | ")
        self.lblDifficulty.text = uiModel.difficulty ?? ""
        self.imgMain.kf.setImage(with: URL(string: uiModel.imgUrl ?? "" ))
        self.tappedOnFavourite = uiModel.tappedOnFavourite
        
        if uiModel.isFavourite {
            self.btnFavourite.tintColor = .appRed
        } else {
            self.btnFavourite.tintColor = .white
        }
        
        // Show played indicator if room has been played
        showPlayedIndicator(uiModel.isPlayed)
    }
    
    private func showPlayedIndicator(_ isPlayed: Bool) {
        if isPlayed {
            if playedBadge == nil {
                let badge = PlayedIndicatorBadge.createBadge()
                imgMain.addSubview(badge)
                NSLayoutConstraint.activate([
                    badge.topAnchor.constraint(equalTo: imgMain.topAnchor, constant: 8),
                    badge.trailingAnchor.constraint(equalTo: imgMain.trailingAnchor, constant: -8)
                ])
                playedBadge = badge
            }
        } else {
            playedBadge?.removeFromSuperview()
            playedBadge = nil
        }
    }
    
}
extension RoomPhotoTVC {
    struct UiModel {
        let arrTheme: [String]?
        let difficulty: String?
        let imgUrl: String?
        let isFavourite : Bool
        let isPlayed: Bool
        var tappedOnFavourite: (() -> Void)?
    }
}
