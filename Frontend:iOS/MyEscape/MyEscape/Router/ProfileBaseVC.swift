//
//  ProfileBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 1/18/24.
//

import UIKit
import Auth0
import JWTDecode
import CommonData
class ProfileBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        loadCards()
        getProfileData()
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
                    
                })
        ))
        
        sections.append(CardTableViewSection(
            ProfileTVC.self,
            item: ProfileTVC.UiModel(
                title: "ContactUs"~,
                img: "contact",
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        
        tableView.reloadCards(for: sections)
    }
    private func getProfileData(){
        if let credentials = LocalStorage.cred{
            guard let jwt = try? decode(jwt: credentials.idToken),
                  let name = jwt["name"].string,
                  let picture = jwt["picture"].string else { return }
            print("Name: \(name)")
            print(jwt)
            print("Picture URL: \(picture)")
        }
    }
}
extension ProfileBaseVC{
    func logout() {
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
}
