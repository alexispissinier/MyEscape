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
    var selectedCompanyId: String? { get }
    var searchResponseModel: SearchResponseModel?{ get }
    var locationList: Bindable<[Value]> { get }
    var companyListNameSelected: Bindable<[CompanyCustom]> { get }
    func getListForCompany(idCompany: String) -> [Value]
    func getListOfCompanyAt(latitude: String, longitude: String)
}

class SearchEscapeRoomVCViewModel: SearchEscapeRoomVCViewModelProtocol  {
    let isLoading: Bindable<Bool> = Bindable(false)
    var selectedCompanyId: String? = nil
    var searchResponseModel: SearchResponseModel? = nil
    
    var locationList: Bindable<[Value]> = Bindable([])
    var companyListNameSelected: Bindable<[CompanyCustom]> = Bindable([])
    
    func getDataForLocation(latitude: String, longitude: String) {
        self.isLoading.update(with: true)
        
        var strFilter = (FilterManager.sharedInstance.makeSearchStringFromFilters() ?? "")
        if strFilter.isEmpty {
            strFilter.append("Status eq 'CLOSED'")
        } else {
            strFilter.append(" and Status eq 'OPEN'")
        }
        
        RemoteDataSource.getSearchData(with: SearchRequestModel(skip: FilterManager.sharedInstance.makeSearchStringFromFiltersForNumbers() == "" ? nil : 0, top: FilterManager.sharedInstance.makeSearchStringFromFiltersForNumbers() == "" ? nil : 10000, count: true, orderby: "geo.distance(GPS, geography'POINT(\(latitude) \(longitude))') asc", select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID, address, Description", filter: strFilter) ) { response in
            self.searchResponseModel = response
            self.locationList.update(with: self.removeDuplicateElements( rooms: self.searchResponseModel?.value ?? [] ))
            self.isLoading.update(with: false)
        } failed: { err in
            print(err)
            self.isLoading.update(with: false)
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

            }
        }
        return uniqueRooms
    }
    
    func getListOfCompanyAt(latitude: String, longitude: String) {
        var uniqueCompanyName = [CompanyCustom]()
        for room in self.searchResponseModel?.value ?? [] {
            if room.latitude == latitude && room.longitude == longitude {
                if !uniqueCompanyName.contains(where: {$0.id == room.companyID }) {
                    uniqueCompanyName.append(CompanyCustom(idStr: room.companyID, companyNameStr: room.companyName))
                } else {
                    //print("duplicate")
                }
            } else {
                
            }
            
        }
        
        self.companyListNameSelected.update(with: uniqueCompanyName)
    }
    func getListForCompany(idCompany: String) -> [Value] {
        self.selectedCompanyId = idCompany
        var rooms = [Value]()
        for room in self.searchResponseModel?.value ?? [] {
            if room.companyID == idCompany {
                if !rooms.contains(where: {$0.id == room.id }) {
                    rooms.append(room)
                } else {
                   // print("duplicate")
                }
            } else {
                
            }
            
        }
        return rooms
    }
}
