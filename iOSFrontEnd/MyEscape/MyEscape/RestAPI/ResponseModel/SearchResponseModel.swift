//
//  File.swift
//  
//
//  Created by Kshitij on 27/03/24.
//

import Foundation
import MyEscapeAPI

// MARK: - SearchResponseModel
public struct SearchResponseModel: Codable {
    public let odataContext: String?
    public let odataCount: Int?
    public let searchNextPageParameters: SearchNextPageParameters?
    public let value: [Value]?
    public let odataNextLink: String?

    enum CodingKeys: String, CodingKey {
        case odataContext = "@odata.context"
        case odataCount = "@odata.count"
        case searchNextPageParameters = "@search.nextPageParameters"
        case value
        case odataNextLink = "@odata.nextLink"
    }
}

// MARK: - SearchNextPageParameters
public struct SearchNextPageParameters: Codable {
    public let select: String?
    public let skip, top: Int?
    public let orderby: String?
    public let count: Bool?
}

// MARK: - Value
public struct Value: Codable {
    public let searchScore: Float?
    public let id, latitude, longitude, roomName: String?
    public let urLmedia: String?
    public let difficulty: String?
    public let avgRating, nbOfRating: Int?
    public let companyName: String?
    public let companyID: String?
    public let address: String?
    public let description: String?
    public let themes: [Theme]?

    enum CodingKeys: String, CodingKey {
        case searchScore = "@search.score"
        case id = "ID"
        case latitude, longitude
        case roomName = "RoomName"
        case urLmedia = "URLmedia"
        case difficulty = "Difficulty"
        case avgRating = "AvgRating"
        case nbOfRating = "NbOfRating"
        case companyName = "CompanyName"
        case companyID = "companyID"
        case address = "address"
        case description = "Description"
        case themes
    }
    
    public init(room: Room_by_pkQuery.Data.Room_by_pk, roomId: String) {
           self.searchScore = 0
           self.id = roomId
           self.latitude = room.location?.latitude ?? ""
           self.longitude = room.location?.longitude ?? ""
           self.roomName = room.roomName ?? ""
           self.urLmedia = room.roomMedia?.items.first?.uRLmedia ?? ""
           self.difficulty = room.difficulty ?? ""
           self.avgRating = room.avgRating ?? 0
           self.nbOfRating = room.nbOfRating ?? 0
           self.companyName = room.company?.companyName ?? ""
           self.companyID = room.company?.id ?? ""
           self.address = room.location?.address ?? ""
           self.description = room.description ?? ""
           self.themes = room.theme?.items.map { Theme(theme: $0.theme ?? "") } ?? []
       }
}

// MARK: - Theme
public struct Theme: Codable {
    public let theme: String?

    enum CodingKeys: String, CodingKey {
        case theme = "Theme"
    }
}
