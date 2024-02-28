//
//  RoomDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit

class RoomDetailVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: RoomDetailVCViewModelProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
    }
    
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    func setDependancy(
        viewModel: RoomDetailVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
    
}
extension RoomDetailVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomNameRateTVC.self,
            item: RoomNameRateTVC.UiModel(
                roomName: self.viewModel?.getRoomName(), companyName: self.viewModel?.getCompanyName(), rateValue: self.viewModel?.getRateValue(), instagramUrl: self.viewModel?.getInstagramLink(), facebookUrl: self.viewModel?.getFacebookLink(), youtubeUrl: self.viewModel?.getYoutubeLink(), tripAdvisorUrl: self.viewModel?.getTripAdvisorLink(), twitterUrl: self.viewModel?.getTwitterLink(), selectCompanyTapped: {
                    //open company url
                    
                }, gotoSiteTapped: {
                    guard let url = URL(string: self.viewModel?.getRoomSiteUrl() ?? "") else {
                        return //be safe
                    }
                    
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url)
                    }
                }, instagramTapped: {
                    guard let url = URL(string: self.viewModel?.getInstagramLink() ?? "") else {
                        return //be safe
                    }
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }, facebookTapped: {
                    guard let url = URL(string: self.viewModel?.getFacebookLink() ?? "") else {
                        return //be safe
                    }
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }, tripAdvisorTapped: {
                    guard let url = URL(string: self.viewModel?.getTripAdvisorLink() ?? "") else {
                        return //be safe
                    }
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }, twitterTapped: {
                    guard let url = URL(string: self.viewModel?.getTwitterLink() ?? "") else {
                        return //be safe
                    }
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                })
        ))
        sections.append(CardTableViewSection(
            AddressTVC.self,
            item: AddressTVC.UiModel(
                address: self.viewModel?.getAddress(), tappedOnAddress: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            RoomPhotoTVC.self,
            item: RoomPhotoTVC.UiModel(
                arrTheme: self.viewModel?.getThemes(), difficulty: self.viewModel?.getRoomDifficulty(), imgUrl: self.viewModel?.getRoomImage(), isFavourite: self.viewModel?.isFavorite() ?? false, tappedOnFavourite: {
                    
                }
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomDetailTagsTVC.self,
            item: RoomDetailTagsTVC.UiModel(
                arrTags: ["\((self.viewModel?.getDurationInSec() ?? 0)/60) min", self.viewModel?.getNumberOfPlayers() ?? "", self.viewModel?.getPrice() ?? "", self.viewModel?.getAgeRequirement() ?? ""],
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
                arrFlagImages: self.viewModel?.getLanguages()
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomDifficultyInfo.self,
            item: RoomDifficultyInfo.UiModel(
                strDifficulty: "Difficulté modulable", tappedOnInfo: {
                    
                }
                )
        ))
        
        sections.append(CardTableViewSection(
            RoomRatingTVC.self,
            item: RoomRatingTVC.UiModel(
                strReviews: "10 avis de joueurs", tappedOnReview: {
                    
                }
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
                title: "Description"~, detail: self.viewModel?.getRoomDescription(), onExpandTapped: {
                    
                }
                )
        ))
        
        tableView.reloadCards(for: sections)
    }
}
