//
//  Router+Search.swift
//  MyEscape
//
//  Created by Kshitij on 17/01/24.
//

import Foundation
import UIKit
import CommonData

extension Router {
    static func showAskLocationPermissionPopup(handlerDismiss: (() -> Void)?) {
        let askLocationPermissionVC: LocationPermissionAskVC = .create(with: .search, identifier: "LocationPermissionAskVC")
        askLocationPermissionVC.modalPresentationStyle = .overFullScreen
        askLocationPermissionVC.modalTransitionStyle = .crossDissolve
        askLocationPermissionVC.handlerDismiss = handlerDismiss
        present(askLocationPermissionVC)
    }
    
    static func showSearchOptions(searchResponseModel: SearchResponseModel?, handlerDismiss: ((SearchResponseModel?) -> Void)?) {
        let searchFilter: SearchFilterVC = .create(with: .search, identifier: "SearchFilterVC")
//        searchFilter.modalPresentationStyle = .overFullScreen
        searchFilter.handlerDismiss = handlerDismiss
        searchFilter.searchResponseModel = searchResponseModel
        present(searchFilter)
    }
    
    static func showSearchRoom(fromVc: UIViewController, handlerDismiss: ((Value?) -> Void)?) {
        
        let searchRoom: SearchRoomVC = .create(with: .search, identifier: "SearchRoomVC")
        searchRoom.setDependency(viewModel: SearchRoomViewModel())
//        searchFilter.modalPresentationStyle = .overFullScreen
        searchRoom.handlerDismiss = handlerDismiss
        fromVc.present(searchRoom, animated: true)
    }
}
