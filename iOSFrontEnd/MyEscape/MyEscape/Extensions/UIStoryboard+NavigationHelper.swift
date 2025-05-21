//
//  UIStoryboard+NavigationHelper.swift
//  MyEscape
//
//  Created by Kshitij on 26/07/23.
//

import Foundation
import UIKit

enum Storyboard: String {
    case login = "Login"
    case escapeTabbar = "EscapeTabbar"
    case home = "Home"
    case search = "Search"
    case statistics = "Statistics"
    case favorite = "Favorite"
    case profile = "Profile"
    case company = "Company"
    case addRoom = "AddRoom"
//    case profile = "Profile"
    
    var storyboard: UIStoryboard {
        UIStoryboard(name: self.rawValue, bundle: nil)
    }
}

extension UIViewController {
    class func create<T: UIViewController>(with storybord: Storyboard) -> T {
        let identifier = String(describing: self)
        guard let viewController = storybord.storyboard.instantiateViewController(
            withIdentifier: identifier
        ) as? T else {
            preconditionFailure("Expected view controller with identifier \(identifier) to be of type \(self)")
        }
        return viewController
    }
    class func create<T: UIViewController>(with storybord: Storyboard, identifier: String) -> T {
        guard let viewController = storybord.storyboard.instantiateViewController(
            withIdentifier: identifier
        ) as? T else {
            preconditionFailure("Expected view controller with identifier \(identifier) to be of type \(self)")
        }
        return viewController
    }
}

extension UIViewController {
    func push<T: UIViewController>(to storyboard: Storyboard, type: T.Type) {
        let vc: T = .create(with: storyboard)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func present<T: UIViewController>(to storyboard: Storyboard, type: T.Type) {
        let vc: T = .create(with: storyboard)
        present(vc, animated: true)
    }
}
