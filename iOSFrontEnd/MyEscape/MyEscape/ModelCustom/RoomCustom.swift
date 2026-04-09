//
//  RoomCustom.swift
//  MyEscape
//
//  Created by Kshitij on 12/03/24.
//

import Foundation
import MyEscapeAPI

struct RoomCustom {
    public var id: String?
    public var companyID: String?
    public var roomName: String?
    public var price: String?
    public var minPlayers: Int?
    public var maxPlayers: Int?
    public var description: String?
    public var status: String?
    public var difficulty: String?
    public var isAdaptableDifficulty: Bool?
    public var duration: Int?
    public var minAge: Int?
    public var fouille: Int?
    public var manipulation: Int?
    public var reflexion: Int?
    public var company: CompanyCustom?
    public var languages: [String]?
    
    public var locationLatitude: String?
    public var locationLongitude: String?
    public var theme: [String]?
    public var roomMainImage: [String]?
    public var roomAddress: String?
    public var isPlayed: Bool?
    
    init(obj : CompanyByPKQuery.Data.Company_by_pk.Room.Item) {
        self.id = obj.id
        self.roomName = obj.roomName
        self.status = obj.status
        self.difficulty = obj.difficulty
        
        self.locationLatitude = obj.location?.latitude
        self.locationLongitude = obj.location?.longitude
        self.theme = obj.theme?.items.compactMap({ ob in
            ob.theme
        })
        self.roomMainImage = obj.roomMedia?.items.compactMap({ ob in
            ob.uRLmedia
        })
        self.roomAddress = obj.location?.address
    }
    
    init(obj : Room_by_pkQuery.Data.Room_by_pk) {
        self.companyID = obj.companyID
        self.roomName = obj.roomName
        self.price = obj.price
        self.minPlayers = obj.minPlayers
        self.maxPlayers = obj.maxPlayers
        self.description = obj.description
        self.status = obj.status
        self.difficulty = obj.difficulty
        self.isAdaptableDifficulty = obj.isAdaptableDifficulty
        self.duration = obj.duration
        self.minAge = obj.minAge
        self.fouille = obj.fouille
        self.manipulation = obj.manipulation
        self.reflexion = obj.reflexion
        self.company = CompanyCustom(obj: obj.company)
        self.languages = obj.language?.items.compactMap({ ob in
            ob.language
        })
        
        
        self.locationLatitude = obj.location?.latitude
        self.locationLongitude = obj.location?.longitude
        self.theme = obj.theme?.items.compactMap({ ob in
            ob.theme
        })
        self.roomMainImage = obj.roomMedia?.items.compactMap({ ob in
            ob.uRLmedia
        })
        self.roomAddress = obj.location?.address
    }
    init(obj : RoomUsersQuery.Data.RoomUsers.Item.Room) {
        self.id = obj.id
        self.roomName = obj.roomName
//        self.status = obj.status
        self.difficulty = obj.difficulty
        
        self.locationLatitude = obj.location?.latitude
        self.locationLongitude = obj.location?.longitude
        self.theme = obj.theme?.items.compactMap({ ob in
            ob.theme
        })
        self.roomMainImage = obj.roomMedia?.items.compactMap({ ob in
            ob.uRLmedia
        })
        self.roomAddress = obj.location?.address
        // isPlayed is not available in this specific room object
    }
    
    init(obj : RoomUsersQuery.Data.RoomUsers.Item) {
        self.id = obj.room.id
        self.roomName = obj.room.roomName
        self.difficulty = obj.room.difficulty
        
        self.locationLatitude = obj.room.location?.latitude
        self.locationLongitude = obj.room.location?.longitude
        self.theme = obj.room.theme?.items.compactMap({ ob in
            ob.theme
        })
        self.roomMainImage = obj.room.roomMedia?.items.compactMap({ ob in
            ob.uRLmedia
        })
        self.roomAddress = obj.room.location?.address
        self.isPlayed = obj.isPlayed
    }
    
    init(obj : Value) {
        self.id = obj.id
        self.roomName = obj.roomName
        self.difficulty = obj.difficulty
        self.company = CompanyCustom(companyNameStr: obj.companyName)
        self.locationLatitude = obj.latitude
        self.locationLongitude = obj.longitude
        self.theme = obj.themes?.compactMap({ ob in
            ob.theme
        })
        self.roomMainImage = [obj.urLmedia ?? ""]
    }
    
    init(obj : ExecutegetRecommendationQuery.Data.ExecutegetRecommendation) {
        self.id = obj.id
        self.roomName = obj.roomName
        self.difficulty = obj.difficulty
        
        self.locationLatitude = obj.latitude
        self.locationLongitude = obj.longitude
        self.theme = [obj.themes ?? ""]
        self.roomMainImage = [obj.uRLmedia ?? ""]
    }
    init(obj: UsersQuery.Data.Users.Item.RoomUser.Item.Room) {
            self.id = obj.id
            self.roomName = obj.roomName
            self.difficulty = obj.difficulty
    }
}
