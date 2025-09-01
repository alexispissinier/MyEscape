//
//  Router+AddRoom.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import Foundation
import UIKit
import MyEscapeAPI
import CommonData

extension Router {
    static func addEscapeRoom(roomPlayed: UsersQuery.Data.Users.Item.RoomUser.Item? = nil, roomObj: Value? = nil) {
        let addRoomVC: AddRoomVC = .create(with: .addRoom)
        addRoomVC.setDependancy(viewModel: AddRoomVCViewModel())
        addRoomVC.roomPLayed = roomPlayed
        addRoomVC.roomObj = roomObj
        let navController = UINavigationController(rootViewController: addRoomVC)
        navController.modalPresentationStyle = .fullScreen
        navController.setNavigationBarHidden(true, animated: false) // Hides the top bar
        present(navController)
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
