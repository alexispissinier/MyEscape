//
//  ProfileBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 1/18/24.
//

import UIKit
import Auth0
import Kingfisher
class ProfileBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var imgUser: UIImageView!
    @IBOutlet private weak var lblName: UILabel!
    @IBOutlet private weak var lblEmail: UILabel!
    private var viewModel: ProfileViewModelProtocol!
    
    func setDependency(viewModel: ProfileViewModelProtocol) {
        self.viewModel = viewModel
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setData()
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
    private func setData(){
        let attrString1 = NSMutableAttributedString()
        let attrsReg = [NSAttributedString.Key.font: UIFont.SourceSansProRegular(ofSize: 16.0), NSAttributedString.Key.foregroundColor: UIColor.lightGray]
        let attrsBold = [NSAttributedString.Key.font: UIFont.SourceSansProBold(ofSize: 16.0), NSAttributedString.Key.foregroundColor: UIColor.darkGray]
        attrString1.append(NSMutableAttributedString(string: "Name: ", attributes:attrsReg as [NSAttributedString.Key : Any]))
        attrString1.append(NSMutableAttributedString(string: self.viewModel.userName, attributes:attrsBold as [NSAttributedString.Key : Any]))
        self.lblName.attributedText = attrString1
        
        let attrString2 = NSMutableAttributedString()
        attrString2.append(NSMutableAttributedString(string: "Email: ", attributes:attrsReg as [NSAttributedString.Key : Any]))
        attrString2.append(NSMutableAttributedString(string: viewModel.email, attributes:attrsBold as [NSAttributedString.Key : Any]))
        self.lblEmail.attributedText = attrString2
        
        self.imgUser.kf.setImage(with: URL(string: self.viewModel.image))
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
                    DispatchQueue.main.async {
                        Router.setInitialController()
                    }
                case .failure(let error):
                    print("Failed with: \(error)")
                }
            }
    }
    private func openTerms(){
        // Get the current device's preferred languages
        let preferredLanguage = Locale.preferredLanguages.first ?? "en"
        var strURL = ""
        if preferredLanguage.hasPrefix("fr") {
            strURL = "https://myescapedevstorage.blob.core.windows.net/media/FR_MyEscape_MentionslegalesConditionsGénéralesUtilisation_v1.0.pdf"
        } else{
            strURL = "https://myescapedevstorage.blob.core.windows.net/media/EN_MyEscape_LegalNotice_GeneralTermsOfUse_v1.0.pdf"
        }
        if let url = URL(string: strURL) {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }
    }
    private func openContactUs(){
        let email = "contact@myescapegame.fr"
        if let url = URL(string: "mailto:\(email)") {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
    }
}
