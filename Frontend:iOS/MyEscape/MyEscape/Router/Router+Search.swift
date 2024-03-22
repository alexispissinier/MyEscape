//
//  Router+Search.swift
//  MyEscape
//
//  Created by Kshitij on 17/01/24.
//

import Foundation
import UIKit

extension Router {
    static func showAskLocationPermissionPopup(handlerDismiss: (() -> Void)?) {
        let askLocationPermissionVC: LocationPermissionAskVC = .create(with: .search, identifier: "LocationPermissionAskVC")
        askLocationPermissionVC.modalPresentationStyle = .overFullScreen
        askLocationPermissionVC.modalTransitionStyle = .crossDissolve
        askLocationPermissionVC.handlerDismiss = handlerDismiss
        present(askLocationPermissionVC)
    }
    
    static func showSearchOptions(handlerDismiss: (() -> Void)?) {
        let searchFilter: SearchFilterVC = .create(with: .search, identifier: "SearchFilterVC")
//        searchFilter.modalPresentationStyle = .overFullScreen
        searchFilter.handlerDismiss = handlerDismiss
        present(searchFilter)
    }
}
