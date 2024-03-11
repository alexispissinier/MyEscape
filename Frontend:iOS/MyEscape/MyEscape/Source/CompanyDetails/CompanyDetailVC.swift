//
//  CompanyDetailVC.swift
//  MyEscape
//
//  Created by Kshitij on 23/01/24.
//

import UIKit

class CompanyDetailVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: CompanyDetailVCViewModelProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
        self.viewModel?.getCompanyDetail()
        self.bind()
    }
    
    func setDependancy(
        viewModel: CompanyDetailVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
    
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
//                self?.btnContinue.showLoader(userInteraction: false)
            }else{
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
            CompanyDetailTopTVC.self,
            item: CompanyDetailTopTVC.UiModel(
                imgUrl: self.viewModel?.getCompanyImage(), companyName: self.viewModel?.getCompanyName(), companyURL: self.viewModel?.getCompanySiteUrl(), instagramUrl: self.viewModel?.getInstagramLink(), facebookUrl: self.viewModel?.getFacebookLink(), youtubeUrl: self.viewModel?.getYoutubeLink(), tripAdvisorUrl: self.viewModel?.getTripAdvisorLink(), twitterUrl: self.viewModel?.getTwitterLink(), latitude: 48.854985, longitude: 2.292787, selectVisitSiteTapped: {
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
        
        let arrAddress = self.viewModel?.getAddresses()
        var arrAddressItems = [AddressTVC.UiModel]()
        
        for obj in (arrAddress ?? []) {
            arrAddressItems.append(AddressTVC.UiModel(
                address: obj, tappedOnAddress: {
                    
                }
            ))
        }
        
        sections.append(CardTableViewSection(
            PhoneNumberTVC.self,
            item: PhoneNumberTVC.UiModel(
                address: self.viewModel?.getCompanyPhoneNumber(), tappedOnPhoneNumber: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            MailTVC.self,
            item: MailTVC.UiModel(
                mailAddress: self.viewModel?.getCompanyPhoneNumber(), tappedOnMail: {
                    
                }
                )
        ))
        sections.append(CardTableViewSection(
            CompanyDescriptionTVC.self,
            item: CompanyDescriptionTVC.UiModel(
                title: "A propos", detail: self.viewModel?.getCompanyDescription(), onExpandTapped: {
                    
                }
                )
        ))
        
        sections.append(CardTableViewSection(
            HeaderTVC.self,
            item: HeaderTVC.UiModel(
                title: "Toutes les salles"
                )
        ))
        
        for room in (self.viewModel?.getCompanyRooms() ?? []) {
            sections.append(CardTableViewSection(
                RoomListTVC.self,
                item: RoomListTVC.UiModel(
                    title: room.roomName, theme: room.theme.items.first?.theme ?? "", difficulty: room.difficulty ?? "", imgUrl: room.roomMedia.items.first?.uRLmedia ?? "", selectRowTapped: {
                        Router.showRoomDetail(comp: nil)
                    }
            )))
        }
        
        tableView.reloadCards(for: sections)
    }
}
