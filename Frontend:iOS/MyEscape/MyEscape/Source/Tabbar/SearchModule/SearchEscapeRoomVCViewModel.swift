//
//  SearchEscapeRoomVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 14/02/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
import MyEscapeAPI
protocol SearchEscapeRoomVCViewModelProtocol {
    func getDataForLocation()
    
    var isLoading: Bindable<Bool> { get }
    
    var searchResponseModel: SearchResponseModel?{ get }
    var locationList: Bindable<[Value]> { get }
    var companyList: Bindable<[CompaniesQuery.Data.Companies.Item]> { get }
    func getListForCompany(idCompany: String) -> [Value]
}

class SearchEscapeRoomVCViewModel: SearchEscapeRoomVCViewModelProtocol  {
    let isLoading: Bindable<Bool> = Bindable(false)
    
    var searchResponseModel: SearchResponseModel? = nil
    
    var locationList: Bindable<[Value]> = Bindable([])
    var companyList: Bindable<[CompaniesQuery.Data.Companies.Item]> = Bindable([])
    
    func getDataForLocation() {
        self.isLoading.update(with: true)
        
        RemoteDataSource.getSearchData(with: SearchRequestModel(skip: 0, top: 10000, count: true, orderby: "geo.distance(GPS, geography'POINT(75.906240 30.310144)') asc", select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes")) { response in
            print(response)
            self.searchResponseModel = response
            self.locationList.update(with: self.removeDuplicateElements( rooms: self.searchResponseModel?.value ?? [] ))
        } failed: { err in
            print(err)
        }
    }
    
    func removeDuplicateElements(rooms: [Value]) -> [Value] {
        var uniqueRooms = [Value]()
        for room in rooms {
            if !uniqueRooms.contains(where: {$0.id == room.id }) {
                uniqueRooms.append(room)
            } else {
                print("duplicate")
            }
        }
        return uniqueRooms
    }
    
    func getListForCompany(idCompany: String) -> [Value] {
        if self.locationList.value.count < 5 {
            return []
        }
        return [self.locationList.value[0], self.locationList.value[1], self.locationList.value[2]]
    }
}
