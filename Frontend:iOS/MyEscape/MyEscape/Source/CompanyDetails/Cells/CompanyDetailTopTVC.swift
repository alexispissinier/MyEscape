//
//  CompanyDetailTopTVC.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import UIKit
import Cosmos
import GoogleMaps
import Kingfisher

class CompanyDetailTopTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var imgCompany: UIImageView!
    @IBOutlet weak var lblCompanyName: UILabel!
    @IBOutlet weak var vwStars: CosmosView!
    @IBOutlet weak var vwInstagram: UIView!
    @IBOutlet weak var vwFacebook: UIView!
    @IBOutlet weak var vwTripAdvisor: UIView!
    @IBOutlet weak var vwYoutube: UIView!
    @IBOutlet weak var vwTwitter: UIView!
    @IBOutlet weak var vwVisitSite: UIView!
    @IBOutlet weak var mapVw: GMSMapView!
    var selectVisitSiteTapped: (() -> Void)?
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
        guard let uiModel = model as? CompanyDetailTopTVC.UiModel else { return }
        self.lblCompanyName.text = uiModel.companyName
        self.imgCompany.kf.setImage(with: URL(string: uiModel.imgUrl ?? "" ))
        
        self.vwInstagram.isHidden = uiModel.instagramUrl == nil
        self.vwTwitter.isHidden = uiModel.twitterUrl == nil
        self.vwYoutube.isHidden = uiModel.youtubeUrl == nil
        self.vwTripAdvisor.isHidden = uiModel.tripAdvisorUrl == nil
        self.vwFacebook.isHidden = uiModel.facebookUrl == nil
        self.vwVisitSite.isHidden = uiModel.companyURL == nil
        
        let camera = GMSCameraPosition.camera(withLatitude: uiModel.latitude ?? 0.0, longitude: uiModel.longitude ?? 0.0, zoom: 16.0)
        mapVw.camera = camera
        showMarker(position: camera.target)
        mapVw.isMyLocationEnabled = true
        
        self.selectVisitSiteTapped = uiModel.selectVisitSiteTapped
        self.instagramTapped = uiModel.instagramTapped
        self.facebookTapped = uiModel.facebookTapped
        self.tripAdvisorTapped = uiModel.tripAdvisorTapped
        self.youtubeTapped = uiModel.youtubeTapped
        self.twitterTapped = uiModel.twitterTapped
    }
    
    @IBAction func btnVisitSiteClicked(_ sender: UIButton) {
        self.selectVisitSiteTapped?()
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
    
    
    func showMarker(position: CLLocationCoordinate2D){
            let marker = GMSMarker()
            marker.position = position
            marker.title = "paris"
            marker.snippet = "France"
            marker.map = mapVw
        }
    
}
extension CompanyDetailTopTVC {
    struct UiModel {
        let imgUrl: String?
        let companyName: String?
        let companyURL: String?
        let instagramUrl: String?
        let facebookUrl: String?
        let youtubeUrl: String?
        let tripAdvisorUrl: String?
        let twitterUrl: String?
        let latitude: Double?
        let longitude: Double?
        var selectVisitSiteTapped: (() -> Void)?
        var instagramTapped: (() -> Void)?
        var facebookTapped: (() -> Void)?
        var tripAdvisorTapped: (() -> Void)?
        var youtubeTapped: (() -> Void)?
        var twitterTapped: (() -> Void)?
    }
}

