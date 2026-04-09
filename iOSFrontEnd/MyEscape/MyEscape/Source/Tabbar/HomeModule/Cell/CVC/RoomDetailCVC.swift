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
    
    private var playedBadge: PlayedIndicatorBadge?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        vwBg.cornerRadius = 14
        vwBg.clipsToBounds = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        playedBadge?.removeFromSuperview()
        playedBadge = nil
    }
    
    func showPlayedIndicator(_ isPlayed: Bool) {
        if isPlayed {
            if playedBadge == nil {
                let badge = PlayedIndicatorBadge.createBadge()
                imgBg.addSubview(badge)
                NSLayoutConstraint.activate([
                    badge.topAnchor.constraint(equalTo: imgBg.topAnchor, constant: 8),
                    badge.trailingAnchor.constraint(equalTo: imgBg.trailingAnchor, constant: -8)
                ])
                playedBadge = badge
            }
        } else {
            playedBadge?.removeFromSuperview()
            playedBadge = nil
        }
    }

}
