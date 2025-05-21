//
//  Router+Login.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import Foundation

extension Router {
    
    static func showLoginController() {
        let controller: LoginBaseVC = .create(with: .login)
        setRootController(controller)
    }
    
}
