//
//  FavoriteManager.swift
//  MyEscape
//
//  Created by Kshitij on 15/03/24.
//

import Foundation
import MyEscapeAPI
import Loaf

class FavoriteManager: NSObject {
    
    static var sharedInstance: FavoriteManager = FavoriteManager()
    var favoriteRoomIds=[String]()
    var playedRoomIds=[String]()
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
                    // Also extract played room IDs from the same response
                    self?.playedRoomIds = self?.roomsFavorite.compactMap({ room in
                        room.isPlayed == true ? room.roomID : nil
                    }) ?? []
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func addRemoveRoomToFavorite(roomId: String, fromVc: UIViewController) {
        if favoriteRoomIds.contains(roomId) {
            favoriteRoomIds.removeAll { ob in
                ob == roomId
            }
           // MessageToast.sharedInstance.showToast(message: "Removed from favorite"~, imageName: nil)
            Loaf("Removed from favorite"~, state: .custom(.init(backgroundColor: .hexStringToUIColor(hexStr: "A1A1A1"), textColor: .white, font: UIFont.SourceSansProMedium(ofSize: 20.0), icon: UIImage(named: "remove"), textAlignment: .left, iconAlignment: .right, width: .screenPercentage(0.9))), location: .top, sender: fromVc).show(.short)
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
//            MessageToast.sharedInstance.showToast(message: "Added to favorite"~, imageName: nil)
            Loaf("Added to favorite"~, state: .custom(.init(backgroundColor: .hexStringToUIColor(hexStr: "A1A1A1"), textColor: .white, font: UIFont.SourceSansProMedium(ofSize: 20.0), icon: UIImage(named: "addFav"), textAlignment: .left, iconAlignment: .right, width: .screenPercentage(0.9))), location: .top, sender: fromVc).show(.short)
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
    
    func isRoomPlayed(roomId: String) -> Bool {
        return playedRoomIds.contains(roomId)
    }
    
}
