//
//  RoomNameRateTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit
import Cosmos

class RoomNameRateTVC: UITableViewCell, CardTableViewCell {
    
    @IBOutlet weak var lblVisitSite: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    var selectCompanyTapped: (() -> Void)?
    var gotoSiteTapped: (() -> Void)?
    
    @IBOutlet weak var vwInstagram: UIView!
    @IBOutlet weak var vwFacebook: UIView!
    @IBOutlet weak var vwTripAdvisor: UIView!
    @IBOutlet weak var vwYoutube: UIView!
    @IBOutlet weak var vwTwitter: UIView!
    var instagramTapped: (() -> Void)?
    var facebookTapped: (() -> Void)?
    var tripAdvisorTapped: (() -> Void)?
    var youtubeTapped: (() -> Void)?
    var twitterTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomNameRateTVC.UiModel else { return }

        self.vwInstagram.isHidden = (uiModel.instagramUrl?.isEmpty ?? true)
        self.vwTwitter.isHidden = (uiModel.twitterUrl?.isEmpty ?? true)
        self.vwYoutube.isHidden = (uiModel.youtubeUrl?.isEmpty ?? true)
        self.vwTripAdvisor.isHidden = (uiModel.tripAdvisorUrl?.isEmpty ?? true)
        self.vwFacebook.isHidden = (uiModel.facebookUrl?.isEmpty ?? true)
        
        self.lblCompanyName.attributedText = NSAttributedString(string: uiModel.companyName ?? "", attributes:
                                                                    [.underlineStyle: NSUnderlineStyle.single.rawValue, .font: UIFont.SourceSansProBold(ofSize: 16)])
        self.selectCompanyTapped = uiModel.selectCompanyTapped
        
        self.instagramTapped = uiModel.instagramTapped
        self.facebookTapped = uiModel.facebookTapped
        self.tripAdvisorTapped = uiModel.tripAdvisorTapped
        self.youtubeTapped = uiModel.youtubeTapped
        self.twitterTapped = uiModel.twitterTapped
        self.gotoSiteTapped = uiModel.gotoSiteTapped
        
        self.lblVisitSite.text = "Visit Site"~
        self.lblVisitSite.addUnderline()
        
        self.lblCompanyName.makeSelectable()
    }
    @IBAction func rowSelected(_ sender: UIButton) {
        self.selectCompanyTapped?()
    }
    
    @IBAction func btnVisitSiteClicked(_ sender: UIButton) {
        self.gotoSiteTapped?()
    }
    @IBAction func btnInstagramClicked(_ sender: UIButton) {
        self.instagramTapped?()
    }
    @IBAction func btnFacebookClicked(_ sender: UIButton) {
        self.facebookTapped?()
    }
    @IBAction func btnTripAdvisorClicked(_ sender: UIButton) {
        self.tripAdvisorTapped?()
    }
    @IBAction func btnYoutubeClicked(_ sender: UIButton) {
        self.youtubeTapped?()
    }
    @IBAction func btnTwitterClicked(_ sender: UIButton) {
        self.twitterTapped?()
    }
    
}
extension RoomNameRateTVC {
    struct UiModel {
        let roomName: String?
        let companyName: String?
        let rateValue: Float?
        let instagramUrl: String?
        let facebookUrl: String?
        let youtubeUrl: String?
        let tripAdvisorUrl: String?
        let twitterUrl: String?
        var selectCompanyTapped: (() -> Void)?
        var gotoSiteTapped: (() -> Void)?
        var instagramTapped: (() -> Void)?
        var facebookTapped: (() -> Void)?
        var tripAdvisorTapped: (() -> Void)?
        var youtubeTapped: (() -> Void)?
        var twitterTapped: (() -> Void)?
    }
}
