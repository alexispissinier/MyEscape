//
//  SearchRoomViewModel.swift
//  MyEscape
//
//  Created by Sandeep Singh on 16/08/24.
//

import Foundation
import MyEscapeAPI
import CommonData

protocol SearchRoomViewModelProtocol {
    var isLoading: Bindable<Bool> { get }
    var searchResponseModel: SearchResponseModel?{ get }
    var locationList: Bindable<[Value]> { get }
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameImage: String)
}

class SearchRoomViewModel: AddRoomVCViewModelProtocol {
   
    let isLoading: Bindable<Bool> = Bindable(false)
    let roomUpdated: Bindable<Bool> = Bindable(false)
    var searchResponseModel: SearchResponseModel? = nil
    var locationList: Bindable<[Value]> = Bindable([])
    
    init() {
        
    }
    
    func searchByName(str: String) {
        self.isLoading.update(with: true)
        
        RemoteDataSource.getSuggestionByName(with: SuggestRequestModel(search: "Game", select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID", top: 20, suggesterName: str, fuzzy: true) ) { response in
            self.searchResponseModel = response
            self.locationList.update(with: self.searchResponseModel?.value ?? [] )
            self.isLoading.update(with: false)
        } failed: { err in
            print(err)
        }
        
    }
    
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameImage: String) {
        var user = FavoriteManager.sharedInstance.user
        let query = ExecuteupsertRoomPlayedMutation(userId: user.userId ?? "", roomId: roomId ?? "", gameDateStr: gameResult ?? "", gameDurationInt: gameDuration ?? 0, gameResultStr: gameResult ?? "", isPlayedInt: 1, gameImageStr: gameImage ?? "")//ExecuteupsertFavouriteRoomMutation(userId: user.userId ?? "", roomId: roomId, isFav: 1)
//            MessageToast.sharedInstance.showToast(message: "Added to favorite"~, imageName: nil)
//        Loaf("Added to favorite"~, state: .custom(.init(backgroundColor: .hexStringToUIColor(hexStr: "A1A1A1"), textColor: .white, font: UIFont.SourceSansProMedium(ofSize: 20.0), icon: UIImage(named: "addFav"), textAlignment: .left, iconAlignment: .right, width: .screenPercentage(0.9))), location: .top, sender: fromVc).show(.short)
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                debugPrint(value)
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}
