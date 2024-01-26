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
    
    public init(fullName: String = "",
                email: String = "",
                image: String = "") {
        self.fullName = fullName
        self.email = email
        self.image = image
    }
}
