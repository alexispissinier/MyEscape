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
    func getDataForLocation(latitude: String, longitude: String)
    func setDataForLocation(responseModel: SearchResponseModel?)
    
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
    
    func getDataForLocation(latitude: String, longitude: String) {
        self.isLoading.update(with: true)
        
        RemoteDataSource.getSearchData(with: SearchRequestModel(skip: 0, top: 10000, count: true, orderby: "geo.distance(GPS, geography'POINT(\(latitude) \(longitude))') asc", select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID", filter: FilterManager.sharedInstance.makeSearchStringFromFilters()) ) { response in
            self.searchResponseModel = response
            self.locationList.update(with: self.removeDuplicateElements( rooms: self.searchResponseModel?.value ?? [] ))
            self.isLoading.update(with: false)
        } failed: { err in
            print(err)
        }
    }
    func setDataForLocation(responseModel: SearchResponseModel?) {
        self.searchResponseModel = responseModel
        self.locationList.update(with: self.removeDuplicateElements( rooms: self.searchResponseModel?.value ?? [] ))
        self.isLoading.update(with: false)
    }
    
    func removeDuplicateElements(rooms: [Value]) -> [Value] {
        var uniqueRooms = [Value]()
        for room in rooms {
            if !uniqueRooms.contains(where: {($0.latitude == room.latitude && $0.longitude == room.longitude) }) {
                uniqueRooms.append(room)
            } else {
                print("duplicate")
            }
        }
        return uniqueRooms
    }
    
    func getListForCompany(idCompany: String) -> [Value] {
        var rooms = [Value]()
        for room in self.searchResponseModel?.value ?? [] {
            if room.companyID == idCompany {
                if !rooms.contains(where: {$0.id == room.id }) {
                    rooms.append(room)
                } else {
                    print("duplicate")
                }
            } else {
                
            }
            
        }
        return rooms
    }
}
