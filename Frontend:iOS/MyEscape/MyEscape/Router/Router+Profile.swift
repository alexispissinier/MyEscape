//
//  Router+Profile.swift
//  MyEscape
//
//  Created by Kshitij on 1/18/24.
//

import Foundation
extension Router {
    static func showProfileController() {
        let controller: ProfileBaseVC = .create(with: .profile)
        pushController(controller)
    }
}
