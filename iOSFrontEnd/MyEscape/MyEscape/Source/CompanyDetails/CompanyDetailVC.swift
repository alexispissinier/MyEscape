//
//  CompanyDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit
import CoreLocation
import MapKit
import ProgressHUD

class CompanyDetailVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: CompanyDetailVCViewModelProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
       // self.loadCards()
        self.viewModel?.getCompanyDetail()
        self.bind()
        tableView.contentInset.bottom = 100
    }
    
    func setDependancy(
        viewModel: CompanyDetailVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
    
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
                ProgressHUD.animate()
//                self?.btnContinue.showLoader(userInteraction: false)
            }else{
                ProgressHUD.dismiss()
                // self?.loadCards()
            }
        }
        viewModel?.companyDetail.bind {[weak self] company in
            self?.loadCards()
        }
    }
    
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}
extension CompanyDetailVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            CompanyImageNameTVC.self,
            item: CompanyImageNameTVC.UiModel(
                imgUrl: self.viewModel?.getCompanyImage(), companyName: self.viewModel?.getCompanyName())
        ))
        
        if self.viewModel?.isCompanyClosed() ?? false {
            sections.append(CardTableViewSection(
                RoomClosedTVC.self,
                item: RoomClosedTVC.UiModel(
                    strTitle: "Company closed"
                )
            )
            )
        }
        
        sections.append(CardTableViewSection(
            CompanyDetailTopTVC.self,
            item: CompanyDetailTopTVC.UiModel(
                imgUrl: self.viewModel?.getCompanyImage(), companyName: self.viewModel?.getCompanyName(), companyURL: self.viewModel?.getCompanySiteUrl(), instagramUrl: self.viewModel?.getInstagramLink(), facebookUrl: self.viewModel?.getFacebookLink(), youtubeUrl: self.viewModel?.getYoutubeLink(), tripAdvisorUrl: self.viewModel?.getTripAdvisorLink(), twitterUrl: self.viewModel?.getTwitterLink(), latitude: 48.854985, longitude: 2.292787, locationList: self.viewModel?.getCompanyLocations() ?? [], selectVisitSiteTapped: {
                    guard let url = URL(string: self.viewModel?.getCompanySiteUrl() ?? "") else {
                      return //be safe
                    }
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    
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
        
        let arrAddress = self.viewModel?.getAddresses().unique{$0.address == $1.address }
        var arrAddressItems = [AddressTVC.UiModel]()
        
        for obj in (arrAddress ?? []) {
            arrAddressItems.append(AddressTVC.UiModel(
                address: obj.address, tappedOnAddress: {
                    let coordinate = CLLocationCoordinate2DMake(obj.latitude?.toDouble() ?? 0.0,obj.longitude?.toDouble() ?? 0.0)
                    let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: coordinate, addressDictionary:nil))
                    mapItem.name = obj.address ?? "Room"
                    mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey : MKLaunchOptionsDirectionsModeDriving])
                }
            ))
        }
        
        sections.append(CardTableViewSection(
            AddressTVC.self,
            items: arrAddressItems
        ))
        
        if let phoneNumber = self.viewModel?.getCompanyPhoneNumber(), !phoneNumber.isEmpty {
            sections.append(CardTableViewSection(
                PhoneNumberTVC.self,
                item: PhoneNumberTVC.UiModel(
                    address: self.viewModel?.getCompanyPhoneNumber(), tappedOnPhoneNumber: {
                        if let url = URL(string: "tel://\(self.viewModel?.getCompanyPhoneNumber() ?? "")"), UIApplication.shared.canOpenURL(url) {
                            if #available(iOS 10, *) {
                                UIApplication.shared.open(url)
                            } else {
                                UIApplication.shared.openURL(url)
                            }
                        }
                    }
                    )
            ))
        }
        
        if let email = self.viewModel?.getCompanyEmail(), !email.isEmpty {
            sections.append(CardTableViewSection(
                MailTVC.self,
                item: MailTVC.UiModel(
                    mailAddress: self.viewModel?.getCompanyEmail(), tappedOnMail: {
                        let email = self.viewModel?.getCompanyEmail() ?? ""
                        if let url = URL(string: "mailto:\(email)") {
                          if #available(iOS 10.0, *) {
                            UIApplication.shared.open(url)
                          } else {
                            UIApplication.shared.openURL(url)
                          }
                        }
                    }
                )
            ))
        }
        sections.append(CardTableViewSection(
            CompanyDescriptionTVC.self,
            item: CompanyDescriptionTVC.UiModel(
                title: "About"~, detail: self.viewModel?.getCompanyDescription(), onExpandTapped: {
                    
                }
                )
        ))
        
        sections.append(CardTableViewSection(
            HeaderTVC.self,
            item: HeaderTVC.UiModel(
                title: "All rooms"~
                )
        ))
        
        for room in (self.viewModel?.getCompanyRooms() ?? []) {
            
            let myLocation = CLLocation(latitude: LocationService.sharedInstance.lastLocation?.coordinate.latitude ?? 0.0, longitude: LocationService.sharedInstance.lastLocation?.coordinate.longitude ?? 0.0)

            //room location
            let roomLocation = CLLocation(latitude: room.location?.latitude?.toDouble() ?? 0.0, longitude: room.location?.longitude?.toDouble() ?? 0.0)

            //Measuring my distance to room (in km)
            let distance = myLocation.distance(from: roomLocation) / 1000
            
            sections.append(CardTableViewSection(
                RoomListTVC.self,
                item: RoomListTVC.UiModel(
                    title: room.roomName, theme: room.theme?.items.first?.theme ?? "", difficulty: DifficultyEnum(rawValue: room.difficulty ?? "1")?.displayTitle, distance: LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance), imgUrl: room.roomMedia?.items.first?.uRLmedia ?? "", review: "\(room.nbOfRating ?? 0) "+"Reviews"~, companyName: "", reviewValue: Float(room.avgRating ?? 0), selectRowTapped: {
                        Router.showRoomDetail(room: RoomCustom(obj: room), navController: self.navigationController)
                    }
            )))
        }
        
        tableView.reloadCards(for: sections)
    }
}
