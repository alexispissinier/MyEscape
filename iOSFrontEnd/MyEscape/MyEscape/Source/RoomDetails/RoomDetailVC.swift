//
//  RoomDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit
import CoreLocation
import MapKit
import ProgressHUD

class RoomDetailVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: RoomDetailVCViewModelProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        self.bind()
        //        self.loadCards()
        self.viewModel?.getRoomDetail()
        tableView.contentInset.bottom = 100
    }
    
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    func setDependancy(
        viewModel: RoomDetailVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
    
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
                //                self?.btnContinue.showLoader(userInteraction: false)
                ProgressHUD.animate()
            }else{
                // self?.loadCards()
                ProgressHUD.dismiss()
            }
        }
        viewModel?.roomDetail.bind {[weak self] room in
            self?.loadCards()
        }
    }
    
}
extension RoomDetailVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomNameTVC.self,
            item: RoomNameTVC.UiModel(
                roomName: self.viewModel?.getRoomName())
        )
        )
        if self.viewModel?.isRoomClosed() ?? false {
            sections.append(CardTableViewSection(
                RoomClosedTVC.self,
                item: RoomClosedTVC.UiModel(
                    strTitle: "Room closed"
                )
            )
            )
        }
        
        sections.append(CardTableViewSection(
            RoomNameRateTVC.self,
            item: RoomNameRateTVC.UiModel(
                roomName: self.viewModel?.getRoomName(), companyName: self.viewModel?.getCompanyName(), rateValue: self.viewModel?.getRateValue(), instagramUrl: self.viewModel?.getInstagramLink(), facebookUrl: self.viewModel?.getFacebookLink(), youtubeUrl: self.viewModel?.getYoutubeLink(), tripAdvisorUrl: self.viewModel?.getTripAdvisorLink(), twitterUrl: self.viewModel?.getTwitterLink(), selectCompanyTapped: {
                    //open company url
                    Router.showCompanyDetail(comp: self.viewModel?.getCustomCompany(), navController: self.navigationController)
                    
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
                    let coordinate = CLLocationCoordinate2DMake(self.viewModel?.getAddressLatitude()?.toDouble() ?? 0.0,self.viewModel?.getAddressLongitude()?.toDouble() ?? 0.0)
                    let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: coordinate, addressDictionary:nil))
                    mapItem.name = self.viewModel?.getRoomName()
                    mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey : MKLaunchOptionsDirectionsModeDriving])
                }
            )
        ))
        sections.append(CardTableViewSection(
            RoomPhotoTVC.self,
            item: RoomPhotoTVC.UiModel(
                arrTheme: self.viewModel?.getThemes(), difficulty: self.viewModel?.getRoomDifficulty(), imgUrl: self.viewModel?.getRoomImage(), isFavourite: self.viewModel?.isFavorite() ?? false, isPlayed: self.viewModel?.isRoomPlayed() ?? false, tappedOnFavourite: {
                    if SessionManager.shared.isGuest {
                        SessionManager.shared.requireLogin(from: self)
                        return
                    }
                    FavoriteManager.sharedInstance.addRemoveRoomToFavorite(roomId: self.viewModel?.getRoomId() ?? "", fromVc: self)
                    self.loadCards()
                }
            )
        ))
        
        var arrTags = [String]()
        
        if let duration = self.viewModel?.getDurationInSec() {
            arrTags.append("\(duration) min")
        }
        
        if let numPlayers = self.viewModel?.getNumberOfPlayers() {
            arrTags.append(numPlayers)
        }
        if let price = self.viewModel?.getPrice() {
            arrTags.append(price)
        }
        if let age = self.viewModel?.getAgeRequirement() {
            arrTags.append(age)
        }
        if arrTags.count > 0 {
            sections.append(CardTableViewSection(
                RoomDetailTagsTVC.self,
                item: RoomDetailTagsTVC.UiModel(
                    arrTags: arrTags,
                    arrColorCode: ["980722", "A33E51", "EF9292", "FF8BA1"]
                )
            ))
        }
        
        if let fouille = self.viewModel?.getFouilleValue() {
            sections.append(CardTableViewSection(
                RoomProgressTVC.self,
                item: RoomProgressTVC.UiModel(
                    titleProgress: "Fouille"~, progress: fouille
                )
            ))
        }
        
        if let manipulation = self.viewModel?.getManipulationValue() {
            sections.append(CardTableViewSection(
                RoomProgressTVC.self,
                item: RoomProgressTVC.UiModel(
                    titleProgress: "Handling"~, progress: manipulation
                )
            ))
        }
        
        if let reflexion = self.viewModel?.getReflexionValue() {
            sections.append(CardTableViewSection(
                RoomProgressTVC.self,
                item: RoomProgressTVC.UiModel(
                    titleProgress: "Reflection"~, progress: reflexion
                )
            ))
        }
        
        if let arrLang = self.viewModel?.getLanguages() {
            if arrLang.count > 0 {
                sections.append(CardTableViewSection(
                    RoomLanguageTVC.self,
                    item: RoomLanguageTVC.UiModel(
                        arrFlagImages: arrLang
                    )
                ))
            }
        }
        
        if self.viewModel?.getIsRoomDifficultyAdaptable() ?? false {
            sections.append(CardTableViewSection(
                RoomDifficultyInfo.self,
                item: RoomDifficultyInfo.UiModel(
                    strDifficulty: "Modular difficulty"~, tappedOnInfo: {
                        
                    }
                )
            ))
        }
        
        
        sections.append(CardTableViewSection(
            RoomRatingTVC.self,
            item: RoomRatingTVC.UiModel(
                strReviews: "\(self.viewModel?.getNumberOfRating() ?? 0) "+"Reviews"~, reviewValue: self.viewModel?.getRateValue(), tappedOnReview: {
                    
                }
            )
        ))
        
        sections.append(CardTableViewSection(
            RoomReserveTVC.self,
            item: RoomReserveTVC.UiModel(
                tappedOnReserve: {
                    guard let url = URL(string: self.viewModel?.getRoomSiteUrl() ?? "") else {
                        return //be safe
                    }
                    
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url)
                    }
                },
                tappedOnAddToPlayed: {
                    if SessionManager.shared.isLoggedIn{
                        Router.addEscapeRoom(roomObj: self.viewModel?.getRoomAsValue())
                    } else {
                        SessionManager.shared.requireLogin(from: self)
                    }
                }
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
