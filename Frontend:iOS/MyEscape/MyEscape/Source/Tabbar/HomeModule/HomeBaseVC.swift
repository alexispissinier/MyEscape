//
//  HomeBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
import Kingfisher
class HomeBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var lblHeader: UILabel!
    @IBOutlet private weak var imgSelf: UIImageView!
    private var viewModel: HomeBaseViewModelProtocol!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        self.setDependency()
        self.viewModel.getProfileData()
        self.viewModel.getHomeData()
        self.bind()
        
        
    }
    func setDependency() {
        self.viewModel = HomeBaseViewModel.init()
    }
    func bind() {
        viewModel.isLoading.bind {[weak self]  loading in
            if loading{
//                self?.btnContinue.showLoader(userInteraction: false)
            }else{
                self?.loadCards()
            }
        }
        viewModel.shouldShowSkeleton.bind {[weak self] showSkeleton in
            showSkeleton ? self?.addSkeletonView() : self?.hideSkeletonView()
        }
        viewModel.profileFetchSuccess.bind { [weak self] status in
            guard status else { return }
            self?.setData()
            FavoriteManager.sharedInstance.getAllFavoriteRooms()
        }
    }
    private func addSkeletonView() {
        let screenWidth = UIScreen.main.bounds.width
        showSkeletonView(configurations: [
            .skeleton(frame: .init(x: 0, y: 0, width: screenWidth, height: 100), cornerRadius: 0),
            .skeleton(frame: .init(x: 10, y: 108, width: 100, height: 70), cornerRadius: 4),
            .skeleton(frame: .init(x: 10, y: 188, width: 320, height: 70), cornerRadius: 4),
            .skeleton(frame: .init(x: 10, y: 268, width: screenWidth-20, height: 100), cornerRadius: 4)])
    }
    private func setData(){
        var strHeader = "Greeting"~
        strHeader.append(" \(self.viewModel.userProfile?.fullName ?? "John")!")
        self.lblHeader.text = strHeader
        self.imgSelf.kf.setImage(with: URL(string: self.viewModel.userProfile?.image ?? ""))

    }
    @IBAction func btnSearchPressed(_ sender: Any) {
        if LocationService.sharedInstance.isAskedForPermission() {
//            if LocationService.sharedInstance.isPermissionAllowed() {
//                
//            }
            self.tabBarController?.selectedIndex = 1
        } else {
            Router.showAskLocationPermissionPopup {
                self.tabBarController?.selectedIndex = 1
            }
        }
    }
    
    @IBAction func btnProfileTapped(_ sender: Any) {
        Router.showProfileController(user: UserProfile(fullName: self.viewModel.userProfile?.fullName ?? "Kshitij Gautam", email: self.viewModel.userProfile?.email ?? "kshitij.encode@gmail.com", image: self.viewModel.userProfile?.image ?? ""))
    }
   
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Proche de moi",
                rooms: ["","","",""],
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        sections.append(CardTableViewSection(
            CategoryCollectionTVC.self,
            item: CategoryCollectionTVC.UiModel(
                title: "Thème populaires",
                categories: viewModel.themeList,
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Recommandé pour vous",
                rooms: ["","","",""],
                selectRowTapped: { [weak self] in
                    
                })
        ))
        
        
        tableView.reloadCards(for: sections)
    }

}
