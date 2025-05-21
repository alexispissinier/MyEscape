//
//  FavoriteListVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 18/03/24.
//

import Foundation
import MyEscapeAPI
protocol FavoriteListVCViewModelProtocol {
    func getFavoriteList()
    
    var isLoading: Bindable<Bool> { get }    
    var roomsFavorite: Bindable<[RoomUsersQuery.Data.RoomUsers.Item]?> { get }
    
    func getNumberOfRows()-> Int
    func removeItemAtRow(index: Int)
    func getModelForRow(index: Int) -> RoomUsersQuery.Data.RoomUsers.Item?
}

class FavoriteListVCViewModel: FavoriteListVCViewModelProtocol {
    
    var isLoading: Bindable<Bool> = Bindable(false)
    
    var roomsFavorite: Bindable<[MyEscapeAPI.RoomUsersQuery.Data.RoomUsers.Item]?> = Bindable([])
    
    func getFavoriteList() {
        let query = RoomUsersQuery(userId: FavoriteManager.sharedInstance.user.userId ?? "")
        NetworkService.shared.apollo.fetch(query: query, cachePolicy: .fetchIgnoringCacheCompletely) { [weak self] result in
            switch result {
            case .success(let value):
                if let rooms = value.data?.roomUsers {
                    self?.roomsFavorite.update(with: rooms.items)
                    FavoriteManager.sharedInstance.roomsFavorite = rooms.items
                    FavoriteManager.sharedInstance.favoriteRoomIds = FavoriteManager.sharedInstance.roomsFavorite.compactMap({ ob in
                        ob.roomID
                    }) 
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func getNumberOfRows() -> Int {
        return roomsFavorite.value?.count ?? 0
    }
    
    func getModelForRow(index: Int) -> RoomUsersQuery.Data.RoomUsers.Item? {
        return roomsFavorite.value?[index]
    }
    
    func removeItemAtRow(index: Int) {
        if var arr = self.roomsFavorite.value {
            arr.remove(at: index)
            self.roomsFavorite.update(with: arr)
        }
    }
}
