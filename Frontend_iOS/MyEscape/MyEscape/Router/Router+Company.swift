//
//  Router+Company.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import Foundation
import UIKit
import MyEscapeAPI

extension Router {
    static func showCompanyDetail(comp: CompanyCustom?, navController: UINavigationController?) {
        let controller: CompanyDetailVC = .create(with: .company)
        controller.setDependancy(
            viewModel: CompanyDetailVCViewModel(comp: comp)
        )
        if let nav = navController {
            nav.pushViewController(controller, animated: true)
        } else {
            pushController(controller)
        }
    }
}
