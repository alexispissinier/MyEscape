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
    @IBOutlet weak var mapVw: GMSMapView!
    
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
        
        let camera = GMSCameraPosition.camera(withLatitude: uiModel.latitude ?? 0.0, longitude: uiModel.longitude ?? 0.0, zoom: 16.0)
        mapVw.camera = camera
        showMarker(position: camera.target)
        mapVw.isMyLocationEnabled = true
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
        let starCount: Float?
        let instagramUrl: String?
        let facebookUrl: String?
        let youtubeUrl: String?
        let tripAdvisorUrl: String?
        let twitterUrl: String?
        let latitude: Double?
        let longitude: Double?
        var selectRowTapped: (() -> Void)?
    }
}

