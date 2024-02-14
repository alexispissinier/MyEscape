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
}

class HomeBaseViewModel: HomeBaseViewModelProtocol {
    var userProfile: UserProfile? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    
    var roomList: [HomeQuery.Data.Rooms] = []
    var themeList: [HomeQuery.Data.Themes.Item] = []
    
    func getProfileData(){
        if let credentials = LocalStorage.cred{
            guard let jwt = try? decode(jwt: credentials.idToken),
                  let name = jwt["name"].string,
                  let email = jwt["email"].string,
                  let picture = jwt["picture"].string else { return }
            userProfile = UserProfile.init(fullName: name, email: email, image: picture)
            self.profileFetchSuccess.update(with: true)
        }
    }
    
    func getHomeData(stationList: [HomeQuery.Data.Rooms], themeList: [HomeQuery.Data.Themes] ) {
        self.getHomeData()
    }
    
    func getHomeData() {
        let query = HomeQuery()
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            switch result {
            case .success(let value):
                if let themes = value.data?.themes {
                    self?.themeList.append(contentsOf: themes.items.compactMap({ $0 }))//(contentsOf: themes.items)
                    print(self?.themeList.first?.theme)
                }
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}
