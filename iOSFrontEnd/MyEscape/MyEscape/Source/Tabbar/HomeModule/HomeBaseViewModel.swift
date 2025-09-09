//
//  HomeBaseViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/26/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
import MyEscapeAPI
protocol HomeBaseViewModelProtocol {
    var userProfile: UserProfile? { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    func getProfileData()
    
    var isLoadingNearby: Bindable<Bool> { get }
    var isLoadingNearbyExtra: Bindable<Bool> { get }
    var isLoadingRecomandation: Bindable<Bool> { get }
    var isLoadingThemes: Bindable<Bool> { get }        
    
    var roomNearbyList: [Value]? { get }
    var themeList: [ThemeCustom]? { get }
    var roomRecommendedList: [Value]? { get }
    
    func triggerIsloadingsForSkeleton()
    func getRecomendationData(latitude: String, longitude: String)
    func getThemeData()
    
    func getDataForLocation(latitude: String, longitude: String)
}

class HomeBaseViewModel: HomeBaseViewModelProtocol {
    var isLoadingNearby: Bindable<Bool> = Bindable(false)
    var isLoadingNearbyExtra: Bindable<Bool> = Bindable(false)
    var isLoadingRecomandation: Bindable<Bool> = Bindable(false)
    
    var isLoadingThemes: Bindable<Bool> = Bindable(false)
    
    var userProfile: UserProfile? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    
    var roomNearbyList: [Value]? = []
    var themeList: [ThemeCustom]? = []
    var roomRecommendedList: [Value]? = []
    
    func triggerIsloadingsForSkeleton() {
        self.isLoadingNearby.update(with: true)
        self.isLoadingNearbyExtra.update(with: true)
        self.isLoadingThemes.update(with: true)
        self.isLoadingRecomandation.update(with: true)
    }
    
    func getProfileData(){
        if let credentials = LocalStorage.cred{
            guard let jwt = try? decode(jwt: credentials.idToken),
                  let name = jwt["given_name"].string ?? jwt["nickname"].string,
                  let email = jwt["email"].string,
                  let userId = jwt["sub"].string,
                  let picture = jwt["picture"].string else { return }
            userProfile = UserProfile.init(fullName: name, email: email, image: picture, userId: userId)
            FavoriteManager.sharedInstance.user = userProfile ?? UserProfile(fullName: "", email: "", image: "", userId: "")
            self.profileFetchSuccess.update(with: true)
        }
    }
    
    func getRecomendationData(latitude: String, longitude: String) {
//        self.isLoadingRecomandation.update(with: true)
//        let query = ExecutegetRecommendationQuery(userId: userProfile?.userId ?? "")
//        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
//            self?.isLoadingRecomandation.update(with: false)
//            switch result {
//            case .success(let value):
//                if let rooms = value.data?.executegetRecommendation {
//                    self?.roomRecommendedList = rooms
//                }
//                
//            case .failure(let error):
//                debugPrint(error.localizedDescription)
//            }
//        }
        
        self.isLoadingRecomandation.update(with: true)
        RemoteDataSource.getRecommendationData(
            with: RecommendationRequestModel(
                search: "",
                select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes, companyID",
                scoringProfile: "recommendationProfile",
                scoringParameters: ["location:\(latitude),\(longitude)"],
                top: 10,
                filter: "Status eq 'OPEN'"
            )
        ) { response in
            self.roomRecommendedList = response.value ?? []
            self.isLoadingRecomandation.update(with: false)
        } failed: { err in
            self.isLoadingRecomandation.update(with: false)
        }
    }
    
    func getThemeData() {
        self.isLoadingThemes.update(with: true)
        let query = GetThemeQuery()
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            
            switch result {
            case .success(let value):
                if let themes = value.data?.themes {
                    FilterManager.sharedInstance.arrTheme = themes.items.map({ obj in
                        ThemeCustom(obj: obj)
                    })
                    self?.themeList?.removeAll()
                    for obj in themes.items {
                        if let img = UIImage(named: obj.id ?? "") {
                            self?.themeList?.append(ThemeCustom(obj: obj))
                        }
                    }
                }
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
            self?.isLoadingThemes.update(with: false)
        }
    }
    
    func getDataForLocation(latitude: String, longitude: String) {
        self.isLoadingNearby.update(with: false)
        self.isLoadingNearbyExtra.update(with: true)

        let startTime = Date()
        print("🌍 [Search Nearby] Starting at: \(startTime)")

        RemoteDataSource.getSearchData(
            with: SearchRequestModel(
                skip: 0,
                top: 15,
                count: true,
                orderby: "geo.distance(GPS, geography'POINT(\(latitude) \(longitude))') asc",
                select: "ID , latitude , longitude, RoomName, CompanyName, URLmedia,Difficulty,AvgRating,NbOfRating,themes",
                filter: "Status eq 'OPEN'"
            )
        ) { response in
            let duration = Date().timeIntervalSince(startTime)
            print("✅ [Search Nearby] Completed in \(String(format: "%.2f", duration)) seconds")

            self.roomNearbyList = response.value ?? []
            self.isLoadingNearby.update(with: false)
            self.isLoadingNearbyExtra.update(with: false)

        } failed: { err in
            let duration = Date().timeIntervalSince(startTime)
            print("❌ [Search Nearby] Failed in \(String(format: "%.2f", duration)) seconds with error: \(err)")
        }
    }

    
}
