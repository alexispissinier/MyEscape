//
//  CompanyDetailVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 21/02/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
import MyEscapeAPI
protocol CompanyDetailVCViewModelProtocol {
    func getCompanyDetail()
    
    var isLoading: Bindable<Bool> { get }
    
    
    
    var companyDetail: Bindable<CompanyByPKQuery.Data.Company_by_pk?> { get }
    
    func getCompanyImage()->String
    func getCompanyName()->String
    func getRateValue()->Float
    func getInstagramLink()->String?
    func getFacebookLink()->String?
    func getTripAdvisorLink()->String?
    func getYoutubeLink()->String?
    func getTwitterLink()->String?
    func getAddresses()->[MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk.Room.Item.Location]
    func getCompanyPhoneNumber()->String?
    func getCompanyEmail()->String?
    func getCompanyDescription()->String
    func getCompanySiteUrl()->String
    func getCompanyRooms()->[CompanyByPKQuery.Data.Company_by_pk.Room.Item]
    func getCompanyLocations()-> [LocationForRoom]
    func isCompanyClosed()->Bool?
}

class CompanyDetailVCViewModel: CompanyDetailVCViewModelProtocol  {
    func getCompanyLocations() -> [LocationForRoom] {
        var arrLocs = [LocationForRoom]()
        for loc in (self.companyDetail.value?.room?.items ?? []) {
            let locObj = LocationForRoom()
            locObj.location = loc
            locObj.company = companyDetail.value
            
            arrLocs.append(locObj)
        }
        return arrLocs
    }
    
    func getCompanyRooms() -> [MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk.Room.Item] {
        return self.companyDetail.value?.room?.items ?? [] 
    }
    
    var companyDetail: Bindable<MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk?> = Bindable(nil)
    
    let isLoading: Bindable<Bool> = Bindable(false)
    var companyFromPreviousScreen : CompanyCustom?
    
    init(
        comp:  CompanyCustom? = nil
    ) {
        self.companyFromPreviousScreen = comp
    }
    
    func getCompanyDetail() {
        self.isLoading.update(with: true)
        let query = CompanyByPKQuery(companyId: companyFromPreviousScreen?.id ?? "")
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                if let company = value.data?.company_by_pk {
                    self?.companyDetail.update(with: company)
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func getCompanyImage()->String {
        return companyDetail.value?.companyMedia?.items.first?.uRLmedia ?? ""
       // companyDetail == nil ? companyFromPreviousScreen.
    }
    
    func getCompanyName()->String{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.companyName ?? "") : (companyDetail.value?.companyName ?? "")
    }
    
    func getRateValue()->Float{
        return 3.0
        //return companyDetail.value == nil ? (companyFromPreviousScreen?.companyName ?? "") : (companyDetail.value?.companyName ?? "")
    }
    
    func getInstagramLink()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.instagramURL) : (companyDetail.value?.instagramURL)
    }
    
    func getFacebookLink()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.facebookURL) : (companyDetail.value?.facebookURL)
    }
    
    func getTripAdvisorLink()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.tripadvisorURL) : (companyDetail.value?.tripadvisorURL)
    }
    
    func getYoutubeLink()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.youtubeURL) : (companyDetail.value?.youtubeURL)
    }
    
    func getTwitterLink()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.twitterURL) : (companyDetail.value?.twitterURL)
    }
    
    func getAddresses()->[MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk.Room.Item.Location]{
        return companyDetail.value == nil ? [] : (companyDetail.value?.room?.items.compactMap({ ob in ob.location })) ?? []
    }
    
    func getCompanyPhoneNumber()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.phone) : (companyDetail.value?.phone)
    }
    
    func getCompanyEmail()->String?{
        return nil
//        return companyDetail.value == nil ? (companyFromPreviousScreen?. ?? "") : (companyDetail.value?.phone ?? "")
    }
    
    func getCompanyDescription()->String{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.description ?? "") : (companyDetail.value?.description ?? "")
    }
    
    func getCompanySiteUrl()->String {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.websiteURL ?? "") : (companyDetail.value?.websiteURL ?? "")
    }
    
    func isCompanyClosed()->Bool? {
        return companyDetail.value?.status == "CLOSED"
    }
}
class LocationForRoom {
    var location: CompanyByPKQuery.Data.Company_by_pk.Room.Item?
    var company: CompanyByPKQuery.Data.Company_by_pk?
}
