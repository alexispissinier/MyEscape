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
    var objGameStats: Bindable<GameData?> { get }
    var isLoading: Bindable<Bool> { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    var arrItems: Bindable<[UsersQuery.Data.Users.Item.RoomUser.Item]?> { get }
    func getPlayedHistoryData(sort: OrderBy?)
    func getStatisticsData()
}

class StatisticsViewModel: StatisticsViewModelProtocol {
    let isLoading: Bindable<Bool> = Bindable(false)

    var arrItems: Bindable<[UsersQuery.Data.Users.Item.RoomUser.Item]?> = Bindable([])
    var objGameStats: Bindable<GameData?> = Bindable(nil)
    var userProfile: UserProfile? = nil
//    var arrItems : [UsersQuery.Data.Users.Item.RoomUser.Item]? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    func getPlayedHistoryData(sort: OrderBy?){
        let orderByValue: GraphQLNullable<GraphQLEnum<OrderBy>> = .some(GraphQLEnum(sort?.rawValue ?? "DESC"))
        let orderBy = RoomUserOrderByInput(gameDate: orderByValue)
        
        let query = UsersQuery(userId: FavoriteManager.sharedInstance.user.userId ?? "", orderBy: orderBy)//getPlayedHistoryData()//RoomUsersQuery(userId: user.userId ?? "")
        
        NetworkService.shared.apollo.fetch(query: query, cachePolicy: .fetchIgnoringCacheCompletely) { [weak self] result in
            switch result {
            case .success(let value):
                if let rooms = value.data {
                    if let arr = rooms.users.items.first?.roomUser?.items{
                        self?.arrItems.update(with: arr)
                    }
                }
                
            case .failure(let error):
                self?.isLoading.update(with: false)
                debugPrint(error.localizedDescription)
            }
        }
    }
    func getStatisticsData(){
        let query = ExecutestatsQuery(userId: FavoriteManager.sharedInstance.user.userId ?? "")
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.fetch(query: query, cachePolicy: .fetchIgnoringCacheCompletely) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                if let stats = value.data?.executestats {
                    if let jsonString = stats.first?.json_column{
                        let data = jsonString.data(using: .utf8)!
                            
                            do {
                                let obj = try JSONDecoder().decode(GameData.self, from: data)
                                print(obj)
                                self?.objGameStats.update(with: obj)
                            } catch {
                                print("Error decoding JSON: \(error)")
                                
                            }
                    }
                    
                }
                
            case .failure(let error):
                self?.isLoading.update(with: false)
                debugPrint(error.localizedDescription)
            }
        }
    }
}
