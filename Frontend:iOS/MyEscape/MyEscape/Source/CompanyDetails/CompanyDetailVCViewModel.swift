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
    func getAddresses()->[String]
    func getCompanyPhoneNumber()->String
    func getCompanyEmail()->String
    func getCompanyDescription()->String
    func getCompanySiteUrl()->String
}

class CompanyDetailVCViewModel: CompanyDetailVCViewModelProtocol  {
    var companyDetail: Bindable<MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk?> = Bindable(nil)
    
    let isLoading: Bindable<Bool> = Bindable(false)
    var companyFromPreviousScreen : CompaniesQuery.Data.Companies.Item?
    
    init(
        comp:  CompaniesQuery.Data.Companies.Item? = nil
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
                    self?.companyDetail = Bindable(company)
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func getCompanyImage()->String {
        return "https://questroom.com/_next/image?url=https%3A%2F%2Fd1m0ythknd9tj.cloudfront.net%2Fmost_popular_escape_room_themes_and_objectives_600x3382x_result_001e038c5d.webp&w=1920&q=75"
//        companyDetail == nil ? companyFromPreviousScreen.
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
    
    func getAddresses()->[String]{
        return companyDetail.value == nil ? companyFromPreviousScreen?.location.items.compactMap({ ob in ob.address }) ?? [] : (companyDetail.value?.location.items.compactMap({ ob in ob.address })) ?? []
    }
    
    func getCompanyPhoneNumber()->String{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.phone ?? "") : (companyDetail.value?.phone ?? "")
    }
    
    func getCompanyEmail()->String{
        return "test@test.com"
//        return companyDetail.value == nil ? (companyFromPreviousScreen?. ?? "") : (companyDetail.value?.phone ?? "")
    }
    
    func getCompanyDescription()->String{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.description ?? "") : (companyDetail.value?.description ?? "")
    }
    
    func getCompanySiteUrl()->String {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.websiteURL ?? "") : (companyDetail.value?.websiteURL ?? "")
    }
    
}
