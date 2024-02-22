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
    
    var locationList: [LocationForCompany] { get }
    var companyList: Bindable<[CompaniesQuery.Data.Companies.Item]> { get }
}

class SearchEscapeRoomVCViewModel: SearchEscapeRoomVCViewModelProtocol  {
    let isLoading: Bindable<Bool> = Bindable(false)
    
    var locationList: [LocationForCompany] = []
    var companyList: Bindable<[CompaniesQuery.Data.Companies.Item]> = Bindable([])
    
    func getDataForLocation() {
        self.isLoading.update(with: true)
        let query = CompaniesQuery()
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                if let company = value.data?.companies {
                    
                    var resultsList = [CompaniesQuery.Data.Companies.Item]()
                    
                    resultsList.append(contentsOf: company.items.compactMap({ $0 }))
                    
                    for obj in resultsList {
                        for loc in obj.location.items {
                            let locObj = LocationForCompany()
                            locObj.location = loc
                            locObj.company = obj
                            
                            self?.locationList.append(locObj)
                            
                        }
                        
                    }
                    
                    self?.companyList.update(with: resultsList)
                    
                    
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
}

class LocationForCompany {
    var location: CompaniesQuery.Data.Companies.Item.Location.Item?
    var company: CompaniesQuery.Data.Companies.Item?
}
