//
//  HomeBaseViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/26/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
import MyEscapeAPI
protocol HomeBaseViewModelProtocol {
    var userProfile: UserProfile? { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    func getProfileData()
    func getHomeData()
    
    var isLoading: Bindable<Bool> { get }
    var shouldShowSkeleton: Bindable<Bool> { get }
    
    
    var roomList: [HomeQuery.Data.Rooms.Item] { get }
    var themeList: [HomeQuery.Data.Themes.Item] { get }
}

class HomeBaseViewModel: HomeBaseViewModelProtocol {
    var userProfile: UserProfile? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    let isLoading: Bindable<Bool> = Bindable(false)
    let shouldShowSkeleton: Bindable<Bool> = Bindable(false)
    
    var roomList: [HomeQuery.Data.Rooms.Item] = []
    var themeList: [HomeQuery.Data.Themes.Item] = []
    
    func getProfileData(){
        if let credentials = LocalStorage.cred{
            guard let jwt = try? decode(jwt: credentials.idToken),
                  let name = jwt["name"].string,
                  let email = jwt["email"].string,
                  let userId = jwt["sub"].string,
                  let picture = jwt["picture"].string else { return }
            userProfile = UserProfile.init(fullName: name, email: email, image: picture, userId: userId)
            FavoriteManager.sharedInstance.user = userProfile ?? UserProfile(fullName: "", email: "", image: "", userId: "")
            self.profileFetchSuccess.update(with: true)
        }
    }
    
    func getHomeData(stationList: [HomeQuery.Data.Rooms], themeList: [HomeQuery.Data.Themes] ) {
        self.getHomeData()
    }
    
    func getHomeData() {
        self.isLoading.update(with: true)
        self.shouldShowSkeleton.update(with: true)
        let query = HomeQuery()
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            self?.shouldShowSkeleton.update(with: false)
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                if let themes = value.data?.themes {
                    self?.themeList.append(contentsOf: themes.items.compactMap({ $0 }))
                }
                if let rooms = value.data?.rooms {
                    self?.roomList.append(contentsOf: rooms.items.compactMap({ $0 }))
                }
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}
