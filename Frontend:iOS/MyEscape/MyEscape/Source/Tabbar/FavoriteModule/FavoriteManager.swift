//
//  FavoriteManager.swift
//  MyEscape
//
//  Created by Kshitij on 15/03/24.
//

import Foundation
import MyEscapeAPI

class FavoriteManager: NSObject {
    
    static var sharedInstance: FavoriteManager = FavoriteManager()
    var favoriteRoomIds=[String]()
    var roomsFavorite = [RoomUsersQuery.Data.RoomUsers.Item]()
    var user = UserProfile()
    
    func getAllFavoriteRooms() {
        //fill favoriteRoomIds
        let query = RoomUsersQuery(userId: user.userId ?? "")
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            switch result {
            case .success(let value):
                if let rooms = value.data?.roomUsers {
                    self?.roomsFavorite = rooms.items
                    self?.favoriteRoomIds = self?.roomsFavorite.compactMap({ ob in
                        ob.roomID
                    }) ?? []
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func addRemoveRoomToFavorite(roomId: String) {
        if favoriteRoomIds.contains(roomId) {
            favoriteRoomIds.removeAll { ob in
                ob == roomId
            }
            MessageToast.sharedInstance.showToast(message: "Removed from favorite"~, imageName: nil)
            //Call remove API
            let query = ExecuteupsertFavouriteRoomMutation(userId: user.userId ?? "", roomId: roomId, isFav: 0)
            NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
                switch result {
                case .success(let value):
                    debugPrint(value)
                case .failure(let error):
                    debugPrint(error.localizedDescription)
                }
            }
            
        } else {
            favoriteRoomIds.append(roomId)
            //Call add API
            let query = ExecuteupsertFavouriteRoomMutation(userId: user.userId ?? "", roomId: roomId, isFav: 1)
            MessageToast.sharedInstance.showToast(message: "Added to favorite"~, imageName: nil)
            NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
                switch result {
                case .success(let value):
                    debugPrint(value)
                case .failure(let error):
                    debugPrint(error.localizedDescription)
                }
            }
            
        }
        
    }
    
    func isRoomFavorite(roomId: String) -> Bool {
        return favoriteRoomIds.contains(roomId)
    }
    
}
