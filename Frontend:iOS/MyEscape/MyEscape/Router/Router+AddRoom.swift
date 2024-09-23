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
}
