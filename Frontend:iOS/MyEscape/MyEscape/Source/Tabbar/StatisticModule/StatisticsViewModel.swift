//
//  StatisticsViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/29/24.
//

import Foundation
import MyEscapeAPI
protocol StatisticsViewModelProtocol {
    var userProfile: UserProfile? { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    var arrItems: [UsersQuery.Data.Users.Item.RoomUser.Item]? { get }
    func getProfileData()
    func getPlayedHistoryData()
}

class StatisticsViewModel: StatisticsViewModelProtocol {
    
    var arrItems: [UsersQuery.Data.Users.Item.RoomUser.Item]?  = []
    var userProfile: UserProfile? = nil
//    var arrItems : [UsersQuery.Data.Users.Item.RoomUser.Item]? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    func getProfileData(){
        
    }
    
    func getPlayedHistoryData(){
        let query = UsersQuery(userId: FavoriteManager.sharedInstance.user.userId ?? "")//getPlayedHistoryData()//RoomUsersQuery(userId: user.userId ?? "")
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            switch result {
            case .success(let value):
                if let rooms = value.data {
                    self?.arrItems = rooms.users.items.first?.roomUser?.items
                    
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}
