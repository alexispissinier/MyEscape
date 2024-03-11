//
//  RoomDetailVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 22/02/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
import MyEscapeAPI
protocol RoomDetailVCViewModelProtocol {
    func getRoomDetail()
    
    var isLoading: Bindable<Bool> { get }
    
//    var companyDetail: Bindable<CompanyByPKQuery.Data.Company_by_pk?> { get }
    
    func getRoomImage()->String
    func getRoomName()->String
    func getCompanyName()->String
    func getRateValue()->Float
    func getInstagramLink()->String?
    func getFacebookLink()->String?
    func getTripAdvisorLink()->String?
    func getYoutubeLink()->String?
    func getTwitterLink()->String?
    func getAddress()->String?
    func getRoomDifficulty()->String?
    func getThemes()->[String]
    func getRoomDescription()->String?
    func getRoomSiteUrl()->String?
    func getReserveSiteUrl()->String?
    func getDurationInSec()->Int?
    func getAgeRequirement()->String?
    func getNumberOfPlayers()->String?
    func getPrice()->String?
    func getLanguages()->[String]
    func isFavorite()->Bool
}

class RoomDetailVCViewModel: RoomDetailVCViewModelProtocol  {
    
    var companyDetail: Bindable<MyEscapeAPI.CompanyByPKQuery.Data.Company_by_pk?> = Bindable(nil)
    
    let isLoading: Bindable<Bool> = Bindable(false)
    var companyFromPreviousScreen : CompaniesQuery.Data.Companies.Item?
    
    init(
        comp:  CompaniesQuery.Data.Companies.Item? = nil
    ) {
        self.companyFromPreviousScreen = comp
    }
    
    func getRoomDetail() {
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
    
    func getRoomImage()->String {
        return "https://questroom.com/_next/image?url=https%3A%2F%2Fd1m0ythknd9tj.cloudfront.net%2Fmost_popular_escape_room_themes_and_objectives_600x3382x_result_001e038c5d.webp&w=1920&q=75"
//        companyDetail == nil ? companyFromPreviousScreen.
    }
    
    func getRoomName()->String{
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
    
    func getAddress()->String?{
        return companyDetail.value == nil ? companyFromPreviousScreen?.room.items.first?.location?.address : companyDetail.value?.room.items.first?.location?.address
    }
    
    func getRoomDescription()->String?{
        return companyDetail.value == nil ? (companyFromPreviousScreen?.description ?? "") : (companyDetail.value?.description ?? "")
    }
    
    func getCompanySiteUrl()->String? {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.websiteURL ?? "") : (companyDetail.value?.websiteURL ?? "")
    }
    
    func getCompanyName() -> String {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.companyName ?? "") : (companyDetail.value?.companyName ?? "")
    }
    
    func getRoomDifficulty() -> String? {
        return "Difficile"
    }
    
    func getThemes() -> [String] {
        return ["Science-Fiction", "Fantastique" ]
    }
    
    func getRoomSiteUrl() -> String? {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.websiteURL ?? "") : (companyDetail.value?.websiteURL ?? "")
    }
    
    func getReserveSiteUrl() -> String?  {
        return companyDetail.value == nil ? (companyFromPreviousScreen?.websiteURL ?? "") : (companyDetail.value?.websiteURL ?? "")
    }
    
    func getDurationInSec() -> Int? {
        return 60
    }
    
    func getAgeRequirement() -> String? {
        return "min 10 year"
    }
    
    func getLanguages() -> [String] {
        return ["https://cdn.britannica.com/82/682-004-F0B47FCB/Flag-France.jpg", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXaKoxDqi5no-zMwoogpVG1ps1W03zK9P79g&usqp=CAU"]
    }
    func getNumberOfPlayers() -> String? {
        return "10ans min"
    }
    
    func getPrice() -> String? {
        return "17€ - 28€"
    }
    
    func isFavorite()->Bool {
        return true
    }
    
}
