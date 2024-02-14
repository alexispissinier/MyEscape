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
                imgUrl: "https://questroom.com/_next/image?url=https%3A%2F%2Fd1m0ythknd9tj.cloudfront.net%2Fmost_popular_escape_room_themes_and_objectives_600x3382x_result_001e038c5d.webp&w=1920&q=75", companyName: "The One Escape", starCount: 3.0, instagramUrl: "", facebookUrl: "", youtubeUrl: "", tripAdvisorUrl: "", twitterUrl: "", latitude: 48.854985, longitude: 2.292787, selectRowTapped: {
                    
                })
        ))
        sections.append(CardTableViewSection(
            AddressTVC.self,
            item: AddressTVC.UiModel(
                address: "39 Rue de Palestro, 75002 Paris", tappedOnAddress: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            AddressTVC.self,
            item: AddressTVC.UiModel(
                address: "39 Rue de Palestro, 75002 Paris", tappedOnAddress: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            AddressTVC.self,
            item: AddressTVC.UiModel(
                address: "39 Rue de Palestro, 75002 Paris", tappedOnAddress: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            PhoneNumberTVC.self,
            item: PhoneNumberTVC.UiModel(
                address: "04 61 76 94 32", tappedOnPhoneNumber: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            PhoneNumberTVC.self,
            item: PhoneNumberTVC.UiModel(
                address: "escape@escape.com", tappedOnPhoneNumber: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            CompanyDescriptionTVC.self,
            item: CompanyDescriptionTVC.UiModel(
                title: "A propos", detail: "Hiver 1934. 23h42.\nLe mythique Orient-Express poursuit son voyage en direction d’Istanbul dans le luxe et le calme.", onExpandTapped: {
                    
                }
                )
        ))
        
        sections.append(CardTableViewSection(
            HeaderTVC.self,
            item: HeaderTVC.UiModel(
                title: "Toutes les salles"
                )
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
