//
//  ProfileBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 1/18/24.
//

import UIKit
import Auth0

class ProfileBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var imgUser: UIImageView!
    @IBOutlet private weak var lblName: UILabel!
    @IBOutlet private weak var lblEmail: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        loadCards()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnDeleteAccountTapped(_ sender: Any) {
        logout()
    }
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            ProfileTVC.self,
            item: ProfileTVC.UiModel(
                title: "Logout"~,
                img: "logout",
                selectRowTapped: { [weak self] in
                    self?.logout()
                })
        ))
        
        sections.append(CardTableViewSection(
            ProfileTVC.self,
            item: ProfileTVC.UiModel(
                title: "Terms"~,
                img: "legal",
                selectRowTapped: { [weak self] in
                    self?.openTerms()
                })
        ))
        
        sections.append(CardTableViewSection(
            ProfileTVC.self,
            item: ProfileTVC.UiModel(
                title: "ContactUs"~,
                img: "contact",
                selectRowTapped: { [weak self] in
                    self?.openContactUs()
                })
        ))
        
        
        tableView.reloadCards(for: sections)
    }
}
extension ProfileBaseVC{
    private func logout() {
        Auth0
            .webAuth()
            .clearSession { result in
                switch result {
                case .success:
                    UserDefaults.standard.removeObject(forKey: "isLoggedIn")
                    UserDefaults.standard.synchronize()
                    Router.setInitialController()
                case .failure(let error):
                    print("Failed with: \(error)")
                }
            }
    }
    private func openTerms(){
        if let url = URL(string: "https://www.myescapegame.fr") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
    }
    private func openContactUs(){
        let email = "foo@bar.com"
        if let url = URL(string: "mailto:\(email)") {
          if #available(iOS 10.0, *) {
            UIApplication.shared.open(url)
          } else {
            UIApplication.shared.openURL(url)
          }
        }
    }
}
