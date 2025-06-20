//
//  File.swift
//  
//
//  Created by Kshitij on 27/03/24.
//

import Foundation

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
}

// MARK: - Theme
public struct Theme: Codable {
    public let theme: String?

    enum CodingKeys: String, CodingKey {
        case theme = "Theme"
    }
}
