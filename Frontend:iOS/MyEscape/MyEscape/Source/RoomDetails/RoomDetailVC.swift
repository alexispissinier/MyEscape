//
//  RoomDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit

class RoomDetailVC: UIViewController {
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
extension RoomDetailVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomNameRateTVC.self,
            item: RoomNameRateTVC.UiModel(
                roomName: "Le crime de l’Orient - Express", companyName: "The One Escape ", rateValue: 3.0, selectCompanyTapped: {
                    //open company url
                    guard let url = URL(string: "http://www.google.com") else {
                      return //be safe
                    }

                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url)
                    }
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
            RoomPhotoTVC.self,
            item: RoomPhotoTVC.UiModel(
                arrTheme: ["Science-Fiction", "Fantastique"], difficulty: "Difficile", imgUrl: "https://ca-times.brightspotcdn.com/dims4/default/e8faef4/2147483647/strip/true/crop/5955x3969+115+0/resize/2000x1333!/quality/75/?url=https%3A%2F%2Fcalifornia-times-brightspot.s3.amazonaws.com%2F7e%2F5b%2Fdff4405d4a94af3b208cfadcd533%2Fla-photos-1staff-866901-et-maze-rooms-02-mjc.JPG"
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomDetailTagsTVC.self,
            item: RoomDetailTagsTVC.UiModel(
                arrTags: ["60min", "2-6 joueurs", "17€ - 28€", "10ans min"],
                arrColorCode: ["980722", "A33E51", "EF9292", "FF8BA1"]
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomProgressTVC.self,
            item: RoomProgressTVC.UiModel(
                titleProgress: "Fouille", progress: 0.5
                )
        ))
        sections.append(CardTableViewSection(
            RoomProgressTVC.self,
            item: RoomProgressTVC.UiModel(
                titleProgress: "Manipulation", progress: 0.3
                )
        ))
        sections.append(CardTableViewSection(
            RoomProgressTVC.self,
            item: RoomProgressTVC.UiModel(
                titleProgress: "Reflexion", progress: 0.25
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomLanguageTVC.self,
            item: RoomLanguageTVC.UiModel(
                arrFlagImages: [""]
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomReserveTVC.self,
            item: RoomReserveTVC.UiModel(
                
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomDescriptionTVC.self,
            item: RoomDescriptionTVC.UiModel(
                title: "Description", detail: "Hiver 1934. 23h42.\nLe mythique Orient-Express poursuit son voyage en direction d’Istanbul dans le luxe et le calme Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse libero augue, vestibulum et ex tempor, rutrum blandit risus. Maecenas blandit lorem id risus luctus finibus. Vivamus vestibulum interdum nisi. Donec cursus odio . ...voir plus", onExpandTapped: {
                    
                }
                )
        ))
        
        tableView.reloadCards(for: sections)
    }
}
