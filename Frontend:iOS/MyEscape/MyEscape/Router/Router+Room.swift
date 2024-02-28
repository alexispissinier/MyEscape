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
    static func showRoomDetail(comp:  CompaniesQuery.Data.Companies.Item?) {
        let controller: RoomDetailVC = .create(with: .company)
        controller.setDependancy(
            viewModel: RoomDetailVCViewModel(comp: comp)
        )
        pushController(controller)
    }
}
