//
//  Router+AddRoom.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import Foundation
import UIKit
import MyEscapeAPI

extension Router {
    static func addEscapeRoom(roomPLayed : UsersQuery.Data.Users.Item.RoomUser.Item? = nil) {
        let addRoomVC: AddRoomVC = .create(with: .addRoom)
        addRoomVC.setDependancy(viewModel: AddRoomVCViewModel())
        addRoomVC.modalPresentationStyle = .overFullScreen
        addRoomVC.roomPLayed = roomPLayed
        present(addRoomVC)
    }
    
    static func showPopup(fromVc: UIViewController, imgName: String = "", heading: String = "", message: String = "", accept: String = "",  handlerOkDismiss: (() -> Void)?) {
        let popUp: PopUpVC = .create(with: .addRoom, identifier: "PopUpVC")
        
        popUp.imgName = imgName
        popUp.heading = heading
        popUp.message = message
        popUp.accept = accept
        
        popUp.modalPresentationStyle = .overFullScreen
        popUp.modalTransitionStyle = .crossDissolve
        popUp.handlerOkDismiss = handlerOkDismiss
        fromVc.present(popUp, animated: true)
    }
}
