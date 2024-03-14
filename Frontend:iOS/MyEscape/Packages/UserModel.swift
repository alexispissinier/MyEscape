//
//  UserModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/24/24.
//

import Foundation
struct UserProfile {
    let fullName: String?
    let email: String?
    let image: String?
    let userId: String?
    public init(fullName: String = "",
                email: String = "",
                image: String = "",
                userId: String = "") {
        self.fullName = fullName
        self.email = email
        self.image = image
        self.userId = userId
    }
}
