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
    
    static func openImagePreview(imageURL:  String?, image: UIImage? , navController: UINavigationController?) {
        let controller: ImagePreviewViewController = .create(with: .statistics)
        controller.pickedImg = image
        controller.pickedImgServerURL = URL(string: imageURL ?? "")
        if let nav = navController {
            nav.pushViewController(controller, animated: false)
        } else {
            pushController(controller)
        }
    }
}
