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
}

class SearchRoomViewModel: SearchRoomViewModelProtocol {
   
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
    
}
