//
//  SearchEscapeRoomVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import GoogleMaps

class SearchEscapeRoomVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet weak var vwBgTopBar: UIView!
    @IBOutlet weak var segmentVW: UISegmentedControl!
    @IBOutlet weak var vwBgSearch: UIView!
    @IBOutlet weak var tfSearch: UITextField!
    @IBOutlet weak var mpView: GMSMapView!
    @IBOutlet weak var vwBgList: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        let camera = GMSCameraPosition.camera(withLatitude: 48.865716, longitude: 2.349014, zoom: 16.0)
        mpView.camera = camera
                showMarker(position: camera.target)
        mpView.isMyLocationEnabled = true
        loadCards()
        self.vwBgList.isHidden = true
        self.vwBgTopBar.backgroundColor = .clear
        
        let titleTextSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white, NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
        let titleTextUnSelectedAttributes = [NSAttributedString.Key.foregroundColor: UIColor.hexStringToUIColor(hexStr: "EF9292"), NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16)]
        segmentVW.setTitleTextAttributes(titleTextUnSelectedAttributes as [NSAttributedString.Key : Any], for: .normal)
        segmentVW.setTitleTextAttributes(titleTextSelectedAttributes as [NSAttributedString.Key : Any], for: .selected)
        
        vwBgSearch.layer.shadowOffset = CGSize(width: 2, height: 2)
        vwBgSearch.layer.shadowColor = UIColor.black.cgColor
        vwBgSearch.layer.shadowOpacity = 0.7
        vwBgSearch.layer.shadowRadius = 4
        vwBgSearch.clipsToBounds = false
        
        segmentVW.layer.shadowOffset = CGSize(width: 2, height: 2)
        segmentVW.layer.shadowColor = UIColor.black.cgColor
        segmentVW.layer.shadowOpacity = 0.3
        segmentVW.layer.shadowRadius = 4
        segmentVW.clipsToBounds = false
        
    }

    @IBAction func mapListSwitched(_ sender: UISegmentedControl) {
        if self.segmentVW.selectedSegmentIndex == 0 {
            self.vwBgList.isHidden = true
            self.vwBgTopBar.backgroundColor = .clear
            self.vwBgSearch.backgroundColor = .white
            vwBgSearch.clipsToBounds = false
            segmentVW.clipsToBounds = false
        } else {
            self.vwBgList.isHidden = false
            self.vwBgTopBar.backgroundColor = .white
            self.vwBgSearch.backgroundColor = .hexStringToUIColor(hexStr: "F2F2F2")
            vwBgSearch.clipsToBounds = true
            segmentVW.clipsToBounds = true
            
        }
    }
    func showMarker(position: CLLocationCoordinate2D){
            let marker = GMSMarker()
            marker.position = position
            marker.title = "paris"
            marker.snippet = "France"
            marker.map = mpView
        }
}
extension SearchEscapeRoomVC: GMSMapViewDelegate{
    
}

extension SearchEscapeRoomVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showCompanyDetail()
                })
        ))
        
        tableView.reloadCards(for: sections)
    }
}
