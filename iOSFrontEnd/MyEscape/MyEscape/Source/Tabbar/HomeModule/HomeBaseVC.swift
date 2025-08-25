//
//  HomeBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
import Kingfisher
import CoreLocation
class HomeBaseVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    @IBOutlet private weak var lblHeader: UILabel!
    @IBOutlet private weak var searchTf: UISearchBar!
    @IBOutlet private weak var imgSelf: UIImageView!
    private var viewModel: HomeBaseViewModelProtocol!//Find a room near you
    var refreshControl: UIRefreshControl!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        searchTf.text = "Find a room near you"~
        searchTf.searchTextField.font = UIFont.SourceSansProRegular(ofSize: 16)
        searchTf.searchTextField.textColor = .hexStringToUIColor(hexStr: "7E8389")
        searchTf.searchTextField.clearButtonMode = .never 
        self.setDependency()
        self.viewModel.triggerIsloadingsForSkeleton()
        self.loadCards()
        self.viewModel.getProfileData()
        self.viewModel.getThemeData()
        if let currentLocation = LocationService.sharedInstance.lastLocation {
            self.viewModel.getRecomendationData(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
            
            self.viewModel.getDataForLocation(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
        }
        self.bind()
        if LocationService.sharedInstance.isAskedForPermission() {
            LocationService.sharedInstance.delegate = self
            LocationService.sharedInstance.startUpdatingLocation()
        } else {
            Router.showAskLocationPermissionPopup {
                LocationService.sharedInstance.delegate = self
                LocationService.sharedInstance.startUpdatingLocation()
            }
        }
        tableView.contentInset.bottom = 100
        refreshControl = UIRefreshControl()
        refreshControl.attributedTitle = NSAttributedString(string: "pullRefresh"~)
        refreshControl.addTarget(self, action: #selector(refresh), for: .valueChanged)
        tableView.addSubview(refreshControl)

    }
    @objc func refresh(_ sender: Any) {
        //  your code to reload tableView
//        self.viewModel.isLoadingNearby.update(with: true)
        if let currentLocation = LocationService.sharedInstance.lastLocation {
            
            self.viewModel.getRecomendationData(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
            
            self.viewModel.getDataForLocation(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
        } else {
            self.refreshControl.endRefreshing()
        }
    }

    func setDependency() {
        self.viewModel = HomeBaseViewModel.init()
    }
    func bind() {
        viewModel.isLoadingNearby.bind {[weak self]  loading in
//            if loading{
//                
//            }else{
//                self?.refreshControl.endRefreshing();
//                self?.loadCards()
//            }
        }
        viewModel.isLoadingNearbyExtra.bind {[weak self]  loading in
            if loading{
                
            }else{
                self?.refreshControl.endRefreshing();
                self?.loadCards()
            }
        }
        
        viewModel.isLoadingThemes.bind {[weak self]  loading in
            if loading{
                
            }else{
                self?.loadCards()
            }
        }
        viewModel.isLoadingRecomandation.bind {[weak self]  loading in
            if loading{
                
            }else{
                self?.loadCards()
            }
        }
        
        viewModel.profileFetchSuccess.bind { [weak self] status in
            guard status else { return }
            self?.setData()
            FavoriteManager.sharedInstance.getAllFavoriteRooms()
            
        }
    }
    private func addSkeletonView() {
//        let screenWidth = UIScreen.main.bounds.width
//        showSkeletonView(configurations: [
//            .skeleton(frame: .init(x: 0, y: 0, width: screenWidth, height: 100), cornerRadius: 0),
//            .skeleton(frame: .init(x: 10, y: 108, width: 100, height: 70), cornerRadius: 4),
//            .skeleton(frame: .init(x: 10, y: 188, width: 320, height: 70), cornerRadius: 4),
//            .skeleton(frame: .init(x: 10, y: 268, width: screenWidth-20, height: 100), cornerRadius: 4)])
    }
    private func setData(){
        var strHeader = "Greeting"~
        if SessionManager.shared.isLoggedIn{
            strHeader.append(" \(self.viewModel.userProfile?.fullName ?? "user"~)!")
        }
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
        if SessionManager.shared.isGuest {
            SessionManager.shared.requireLogin(from: self)
            return
        }
        Router.showProfileController(user: UserProfile(fullName: self.viewModel.userProfile?.fullName ?? "user"~, email: self.viewModel.userProfile?.email ?? "not_available"~, image: self.viewModel.userProfile?.image ?? ""))
    }
   
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Nearby"~,
                rooms: self.viewModel.roomNearbyList?.compactMap({ ob in
                    RoomCustom(obj: ob)
                }),
                isloading: self.viewModel.isLoadingNearbyExtra.value,
                selectRowTapped: { room in
                    Router.showRoomDetail(room: room, navController: self.navigationController)
                })
        ))
        
        sections.append(CardTableViewSection(
            CategoryCollectionTVC.self,
            item: CategoryCollectionTVC.UiModel(
                title: "Popular themes"~,
                isloading: self.viewModel.isLoadingThemes.value,
                categories: viewModel.themeList ?? [],
                selectRowTapped: { [weak self] theme in
                    FilterManager.sharedInstance.resetFilters()
                    FilterManager.sharedInstance.arrSelectedTheme.append(theme)
                    FilterManager.sharedInstance.applyFilter()
                    self?.tabBarController?.selectedIndex = 1
                    if let tbbar = self?.tabBarController as? EscapeTabbarVC {
                        tbbar.updateSearchViewController()
                    }
                })
        ))
        
        sections.append(CardTableViewSection(
            RoomCollectionTVC.self,
            item: RoomCollectionTVC.UiModel(
                title: "Recommended for you"~,
                rooms: self.viewModel.roomRecommendedList?.compactMap({ ob in
                    RoomCustom(obj: ob)
                }),
                isloading: self.viewModel.isLoadingRecomandation.value,
                selectRowTapped: { [weak self] room in
                    Router.showRoomDetail(room: room, navController: self?.navigationController)
                })
        ))
        
        
        tableView.reloadCards(for: sections)
    }

}

extension HomeBaseVC: LocationServiceDelegate {
    func tracingLocation(currentLocation: CLLocation) {
        //Call api for nearby location
        if self.viewModel.isLoadingNearby.value {
            self.viewModel.getRecomendationData(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
            self.viewModel.getDataForLocation(latitude: String(currentLocation.coordinate.latitude), longitude: String(currentLocation.coordinate.longitude))
        }
        
    }
    
    func tracingLocationDidFailWithError(error: NSError) {
        
    }
    
    func updateLocationAuthorizationStatus(status: CLAuthorizationStatus) {
        
    }
    
    
}
