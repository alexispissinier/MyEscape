//
//  Router+Profile.swift
//  MyEscape
//
//  Created by Kshitij on 1/18/24.
//

import Foundation
extension Router {
    static func showProfileController(user: UserProfile?) {
        let controller: ProfileBaseVC = .create(with: .profile)
        controller.setDependency(viewModel: ProfileViewModel(userImage: user?.image, name: user?.fullName, email: user?.email))
        pushController(controller)
    }
}
