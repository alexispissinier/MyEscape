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
    @IBOutlet weak var lblVisitSite: UILabel!
    var selectVisitSiteTapped: (() -> Void)?
    var instagramTapped: (() -> Void)?
    var facebookTapped: (() -> Void)?
    var tripAdvisorTapped: (() -> Void)?
    var youtubeTapped: (() -> Void)?
    var twitterTapped: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        do {
                    // Set the map style by passing the URL of the local file.
                    if let styleURL = Bundle.main.url(forResource: "style", withExtension: "json") {
                        mapVw.mapStyle = try GMSMapStyle(contentsOfFileURL: styleURL)

                    } else {
                        NSLog("Unable to find style.json")
                    }
                } catch {
                    NSLog("One or more of the map styles failed to load. \(error)")
                }
        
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
        
        self.lblVisitSite.text = "Visit Site"~
        self.lblVisitSite.addUnderline()
        
        self.mapVw.isUserInteractionEnabled = false
        
//        let camera = GMSCameraPosition.camera(withLatitude: uiModel.latitude ?? 0.0, longitude: uiModel.longitude ?? 0.0, zoom: 16.0)
//        mapVw.camera = camera
//        showMarker(position: camera.target)
//        mapVw.isMyLocationEnabled = true
        
        var bounds = GMSCoordinateBounds()
        
        for obj in uiModel.locationList {
            if let loc = obj.location, let com = obj.company {
                placeMarker(location: CLLocationCoordinate2D(latitude: loc.location?.latitude?.toDouble() ?? 0.0, longitude: loc.location?.longitude?.toDouble() ?? 0.0), loc: obj)
                
                bounds = bounds.includingCoordinate(CLLocationCoordinate2DMake( loc.location?.latitude?.toDouble() ?? 0.0, loc.location?.longitude?.toDouble() ?? 0.0))
                
            }
         }
//        if uiModel.locationList.count == 1 {
//            let update = GMSCameraUpdate.fit(bounds, withPadding: 50)
//            mapVw.animate(with: update)
//        } else {
            let update = GMSCameraUpdate.fit(bounds, withPadding: 50)
            mapVw.animate(with: update)
//        }
        
        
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
    
    func placeMarker(location: CLLocationCoordinate2D, loc: LocationForRoom) {
        let marker = GMSMarker(position: CLLocationCoordinate2DMake(location.latitude, location.longitude))
        marker.userData = loc
        let icon = UIImage(named: "pinMap")?.withRenderingMode(.alwaysOriginal)
        let markerView = UIImageView(image: icon)
        marker.iconView = markerView
        marker.tracksViewChanges = true
//        clusterManager.add(marker)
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
        var locationList: [LocationForRoom]
        var selectVisitSiteTapped: (() -> Void)?
        var instagramTapped: (() -> Void)?
        var facebookTapped: (() -> Void)?
        var tripAdvisorTapped: (() -> Void)?
        var youtubeTapped: (() -> Void)?
        var twitterTapped: (() -> Void)?
    }
}

