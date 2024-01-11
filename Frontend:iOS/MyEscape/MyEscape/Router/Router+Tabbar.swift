//
//  Router+Tabbar.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import Foundation

extension Router {
    
    static func setTabbar() {
        let controller: EscapeTabbarVC = .create(with: .escapeTabbar)
        setRootController(controller)
    }
    
}
