//
//  File.swift
//  
//
//  Created by Kshitij on 1/19/24.
//

import Foundation
public struct UserCred: Codable {
    public let accessToken: String
    public let tokenType: String
    public let idToken: String
    public let refreshToken: String?
    public let expiresIn: Date
    public let scope: String?
    public let recoveryCode: String?
    
    public init(accessToken: String = "",
                tokenType: String = "",
                idToken: String = "",
                refreshToken: String? = nil,
                expiresIn: Date = Date(),
                scope: String? = nil,
                recoveryCode: String? = nil) {
        self.accessToken = accessToken
        self.tokenType = tokenType
        self.idToken = idToken
        self.refreshToken = refreshToken
        self.expiresIn = expiresIn
        self.scope = scope
        self.recoveryCode = recoveryCode
    }

}
