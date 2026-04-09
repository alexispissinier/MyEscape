//
//  CompanyCustom.swift
//  MyEscape
//
//  Created by Kshitij on 12/03/24.
//

import Foundation
import MyEscapeAPI

struct CompanyCustom {
    public var id: String?
    public var companyName: String?
    public var status: String?
    public var description: String?
    public var phone: String?
    public var email: String?
    public var websiteURL: String?
    public var instagramURL: String?
    public var facebookURL: String?
    public var tripadvisorURL: String?
    public var youtubeURL: String?
    public var twitterURL: String?
    
    init(obj : CompanyByPKQuery.Data.Company_by_pk) {
        self.id = obj.id
        self.companyName = obj.companyName
        self.status = obj.status
        self.description = obj.description
        self.phone = obj.phone
        self.email = obj.email
        self.websiteURL = obj.websiteURL
        self.instagramURL = obj.instagramURL
        self.facebookURL = obj.facebookURL
        self.tripadvisorURL = obj.tripadvisorURL
        self.youtubeURL = obj.youtubeURL
        self.twitterURL = obj.twitterURL
        self.tripadvisorURL = obj.tripadvisorURL
    }
    
    init(obj : CompaniesQuery.Data.Companies.Item) {
        self.id = obj.id
        self.companyName = obj.companyName
        self.status = obj.status
        self.description = obj.description
        self.phone = obj.phone
        self.websiteURL = obj.websiteURL
        self.instagramURL = obj.instagramURL
        self.facebookURL = obj.facebookURL
        self.tripadvisorURL = obj.tripadvisorURL
        self.youtubeURL = obj.youtubeURL
        self.twitterURL = obj.twitterURL
        self.tripadvisorURL = obj.tripadvisorURL
    }
    init(obj : Room_by_pkQuery.Data.Room_by_pk.Company?) {
        self.id = obj?.id
        self.companyName = obj?.companyName
//        self.status = obj.status
//        self.description = obj.description
//        self.phone = obj.phone
        self.websiteURL = obj?.websiteURL
        self.instagramURL = obj?.instagramURL
        self.facebookURL = obj?.facebookURL
        self.tripadvisorURL = obj?.tripadvisorURL
        self.youtubeURL = obj?.youtubeURL
        self.twitterURL = obj?.twitterURL
        self.tripadvisorURL = obj?.tripadvisorURL
    }
    init(idStr : String?) {
        self.id = idStr
    }
    init(companyNameStr : String?) {
        self.companyName = companyNameStr
    }
    init(idStr : String?, companyNameStr : String?) {
        self.id = idStr
        self.companyName = companyNameStr
    }
}

