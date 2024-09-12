//
//  AddRoomVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 01/02/24.
//

import Foundation
import MyEscapeAPI
import Loaf

protocol AddRoomVCViewModelProtocol {
    var isLoading: Bindable<Bool> { get }
    var roomUpdated: Bindable<Bool> { get }
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String])
}

class AddRoomVCViewModel: AddRoomVCViewModelProtocol {
   
    let isLoading: Bindable<Bool> = Bindable(false)
    let roomUpdated: Bindable<Bool> = Bindable(false)
    
    
    init() {
        
    }
    
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String]) {
        var user = FavoriteManager.sharedInstance.user
        let query = ExecuteupsertRoomPlayedMutation(userId: user.userId ?? "", roomId: roomId ?? "", gameDateStr: gameDate ?? "", gameDurationInt: gameDuration ?? 0, gameResultStr: gameResult ?? "", isPlayedInt: 1, gameRatingInt: gameRating ?? 5, gameImageStr: gameImage ?? "", friendsStr: arrFriends.joined(separator: ";") ?? "")//ExecuteupsertFavouriteRoomMutation(userId: user.userId ?? "", roomId: roomId, isFav: 1)
//            MessageToast.sharedInstance.showToast(message: "Added to favorite"~, imageName: nil)
//        Loaf("Added to favorite"~, state: .custom(.init(backgroundColor: .hexStringToUIColor(hexStr: "A1A1A1"), textColor: .white, font: UIFont.SourceSansProMedium(ofSize: 20.0), icon: UIImage(named: "addFav"), textAlignment: .left, iconAlignment: .right, width: .screenPercentage(0.9))), location: .top, sender: fromVc).show(.short)
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                debugPrint(value)
                self?.roomUpdated.update(with: true)
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}
