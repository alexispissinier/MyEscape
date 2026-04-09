//
//  RoomDetailVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 22/02/24.
//

import Foundation
import JWTDecode
import MyEscapeAPI
protocol RoomDetailVCViewModelProtocol {
    func getRoomDetail()
    
    var isLoading: Bindable<Bool> { get }
    
    var roomDetail: Bindable<Room_by_pkQuery.Data.Room_by_pk?> { get }
    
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
    func getIsRoomDifficultyAdaptable() -> Bool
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
    func getFouilleValue()->Float?
    func getManipulationValue()->Float?
    func getReflexionValue()->Float?
    func getCustomCompany()->CompanyCustom?
    func getAddressLatitude()->String?
    func getAddressLongitude()->String?
    
    func getNumberOfRating()->Int?
    func getAvgRating()->Double?
    func getRoomId()->String?
    func getRoomAsValue() -> Value?
    func isRoomClosed()->Bool?
    func isRoomPlayed()->Bool
}

class RoomDetailVCViewModel: RoomDetailVCViewModelProtocol  {
    
    var roomDetail: Bindable<MyEscapeAPI.Room_by_pkQuery.Data.Room_by_pk?> = Bindable(nil)
    
    let isLoading: Bindable<Bool> = Bindable(false)
    var roomFromPreviousScreen : RoomCustom?
    
    init(
        room: RoomCustom? = nil
    ) {
        self.roomFromPreviousScreen = room
    }
    
    func getRoomDetail() {
        self.isLoading.update(with: true)
        let query = Room_by_pkQuery(roomId: roomFromPreviousScreen?.id ?? "")//"de8ae3e0-5ddd-ee11-85f9-00224838aa61")//
        NetworkService.shared.apollo.fetch(query: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                if let room = value.data?.room_by_pk {
                    self?.roomDetail.update(with: room)
                }
                
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func getRoomImage()->String {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.roomMainImage?.first ?? "") :  (roomDetail.value?.roomMedia?.items.first?.uRLmedia ?? (roomFromPreviousScreen?.roomMainImage?.first ?? ""))
    }
    
    func getRoomName()->String{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.roomName ?? "") :  (roomDetail.value?.roomName ?? "")
    }
    
    func getRateValue()->Float {
        return Float(roomDetail.value?.avgRating ?? 0)
    }
    
    func getInstagramLink()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.instagramURL) :  (roomDetail.value?.company?.instagramURL)
    }
    
    func getFacebookLink()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.facebookURL) :  (roomDetail.value?.company?.facebookURL)
    }
    
    func getTripAdvisorLink()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.tripadvisorURL) :  (roomDetail.value?.company?.tripadvisorURL)
    }
    
    func getYoutubeLink()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.youtubeURL) :  (roomDetail.value?.company?.youtubeURL)
    }
    
    func getTwitterLink()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.twitterURL) :  (roomDetail.value?.company?.twitterURL)
    }
    
    func getAddress()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.roomAddress) :  (roomDetail.value?.location?.address)
    }
    
    func getRoomDescription()->String?{
        return roomDetail.value == nil ? (roomFromPreviousScreen?.description ) :  (roomDetail.value?.description)
    }
    
    func getCompanySiteUrl()->String? {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.websiteURL) :  (roomDetail.value?.company?.websiteURL)
    }
    
    func getCompanyName() -> String {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.companyName ?? "") :  (roomDetail.value?.company?.companyName ?? "")
    }
    
    func getRoomDifficulty() -> String? {
        return roomDetail.value == nil ? (DifficultyEnum(rawValue: roomFromPreviousScreen?.difficulty ?? "1")?.displayTitle ) :  (DifficultyEnum(rawValue: roomDetail.value?.difficulty ?? "1")?.displayTitle )
    }
    
    func getIsRoomDifficultyAdaptable() -> Bool {
        return roomDetail.value?.isAdaptableDifficulty ?? false
    }
    
    func getThemes() -> [String] {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.theme ?? []) :  (roomDetail.value?.theme?.items.compactMap({ ob in
            ob.theme
        }) ?? [])
    }
    
    func getRoomSiteUrl() -> String? {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.websiteURL ?? "") :  (roomDetail.value?.company?.websiteURL ?? "")
    }
    
    func getReserveSiteUrl() -> String?  {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.company?.websiteURL ?? "") :  (roomDetail.value?.company?.websiteURL ?? "")
    }
    
    func getDurationInSec() -> Int? {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.duration) :  (roomDetail.value?.duration)
    }
    
    func getAgeRequirement() -> String? {
        return roomDetail.value?.minAge == nil ? nil : "\(roomDetail.value?.minAge ?? 0) "+"years min"~
    }
    
    func getLanguages() -> [String] {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.languages ?? []) :  (roomDetail.value?.language?.items.compactMap({ ob in
            ob.uRLFLag
        }) ?? [])
    }
    func getNumberOfPlayers() -> String? {
        if let room = roomDetail.value {
            if let minPlayers = room.minPlayers {
                if let maxPlayers = room.maxPlayers {
                    return "\(minPlayers)-\(maxPlayers) "+"Players"~
                }
                return "\(minPlayers) "+"Players"~
            }
            if let maxPlayers = room.maxPlayers {
                return "Up to \(maxPlayers) "+"Players"~
            }
            return nil
        }
        if let room = roomFromPreviousScreen {
            if let minPlayers = room.minPlayers {
                if let maxPlayers = room.maxPlayers {
                    return "\(minPlayers)-\(maxPlayers) "+"Players"~
                }
                return "\(minPlayers) "+"Players"~
            }
            if let maxPlayers = room.maxPlayers {
                return "Up to \(maxPlayers) "+"Players"~
            }
            return nil
        }
        return nil
    }
    
    func getPrice() -> String? {
        return roomDetail.value?.price == nil ? nil : (roomDetail.value?.price ?? "0.0")
    }
    
    func getFouilleValue()->Float? {
        return roomDetail.value?.fouille == nil ? nil : Float(roomDetail.value?.fouille ?? 0)/100.0
    }
    
    func getManipulationValue()->Float? {
        return roomDetail.value?.manipulation == nil ? nil : Float(roomDetail.value?.manipulation ?? 0)/100.0
    }
    
    func getReflexionValue()->Float? {
        return roomDetail.value?.reflexion == nil ? nil : Float(roomDetail.value?.reflexion ?? 0)/100.0
    }
    
    func isFavorite()->Bool {
        return FavoriteManager.sharedInstance.isRoomFavorite(roomId: roomFromPreviousScreen?.id ?? "")
    }
    
    func getCustomCompany()->CompanyCustom? {
        return roomDetail.value == nil ? roomFromPreviousScreen?.company : CompanyCustom(obj: roomDetail.value?.company)
    }
    
    func getAddressLatitude()->String? {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.locationLatitude) :  (roomDetail.value?.location?.latitude)
    }
    func getAddressLongitude()->String? {
        return roomDetail.value == nil ? (roomFromPreviousScreen?.locationLongitude) :  (roomDetail.value?.location?.longitude)
    }
    func getNumberOfRating()->Int? {
        return roomDetail.value == nil ? nil :  (roomDetail.value?.nbOfRating)
    }
    func getAvgRating()->Double? {
        return roomDetail.value == nil ? nil :  Double(roomDetail.value?.avgRating ?? 0)
    }
    func getRoomId()->String? {
        return roomFromPreviousScreen?.id
    }
    func isRoomClosed()->Bool? {
        return roomDetail.value?.status == "CLOSED"
    }
    
    func isRoomPlayed()->Bool {
        return roomFromPreviousScreen?.isPlayed ?? false
    }
    
    func getRoomAsValue() -> Value?  {
        if let detail = roomDetail.value {
            return Value(room: detail, roomId: self.roomFromPreviousScreen?.id ?? "")
        } else {
            return nil
        }
    }
}


