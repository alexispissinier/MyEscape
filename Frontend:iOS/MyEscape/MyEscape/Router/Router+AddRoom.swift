//
//  Router+AddRoom.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import Foundation
import UIKit

extension Router {
    static func addEscapeRoom() {
        let addRoomVC: AddRoomVC = .create(with: .addRoom)
        addRoomVC.setDependancy(viewModel: AddRoomVCViewModel())
        addRoomVC.modalPresentationStyle = .overFullScreen
        present(addRoomVC)
    }
}
