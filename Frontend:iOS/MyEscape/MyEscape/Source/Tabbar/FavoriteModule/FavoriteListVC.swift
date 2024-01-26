//
//  FavoriteListVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit

class FavoriteListVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension FavoriteListVC{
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
