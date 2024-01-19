//
//  HomeBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
class HomeBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        loadCards()
    }
    @IBAction func btnSearchPressed(_ sender: Any) {
        if LocationService.sharedInstance.isAskedForPermission() {
//            if LocationService.sharedInstance.isPermissionAllowed() {
//                
//            }
            self.tabBarController?.selectedIndex = 1
        } else {
            Router.showAskLocationPermissionPopup {
                self.tabBarController?.selectedIndex = 1
            }
        }
    }
    
    @IBAction func btnProfileTapped(_ sender: Any) {
        Router.showProfileController()
    }
    
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Proche de moi",
                rooms: ["","","",""],
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        sections.append(CardTableViewSection(
            CategoryCollectionTVC.self,
            item: CategoryCollectionTVC.UiModel(
                title: "Thème populaires",
                categories: ["","","","","",""],
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Recommandé pour vous",
                rooms: ["","","",""],
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        
        tableView.reloadCards(for: sections)
    }

}
