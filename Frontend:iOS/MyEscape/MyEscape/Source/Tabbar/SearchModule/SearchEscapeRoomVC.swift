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
    }

    @IBAction func mapListSwitched(_ sender: UISegmentedControl) {
        if self.segmentVW.selectedSegmentIndex == 0 {
            self.vwBgList.isHidden = true
            self.vwBgTopBar.backgroundColor = .clear
        } else {
            self.vwBgList.isHidden = false
            self.vwBgTopBar.backgroundColor = .white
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
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        sections.append(CardTableViewSection(
            CompanyListTVC.self,
            item: CompanyListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        tableView.reloadCards(for: sections)
    }
}
