//
//  Router+Room.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import Foundation
import UIKit
import MyEscapeAPI

extension Router {
    static func showRoomDetail(room:  RoomCustom, navController: UINavigationController?) {
        let controller: RoomDetailVC = .create(with: .company)
        controller.setDependancy(
            viewModel: RoomDetailVCViewModel(room: room)
        )
        if let nav = navController {
            nav.pushViewController(controller, animated: true)
        } else {
            pushController(controller)
        }
    }
}
