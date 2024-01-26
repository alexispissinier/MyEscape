//
//  CompanyDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit

class CompanyDetailVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
    }
    
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
extension CompanyDetailVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            CompanyDetailTopTVC.self,
            item: CompanyDetailTopTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showRoomDetail()
                })
        ))
        sections.append(CardTableViewSection(
            RoomListTVC.self,
            item: RoomListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showRoomDetail()
                })
        ))
        sections.append(CardTableViewSection(
            RoomListTVC.self,
            item: RoomListTVC.UiModel(
                title: "Proche de moi",
                selectRowTapped: { [weak self] in
                    Router.showRoomDetail()
                })
        ))
        
        tableView.reloadCards(for: sections)
    }
}
