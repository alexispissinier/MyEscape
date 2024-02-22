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
    static func showCompanyDetail(comp:  CompaniesQuery.Data.Companies.Item?) {
        let controller: CompanyDetailVC = .create(with: .company)
        controller.setDependancy(
            viewModel: CompanyDetailVCViewModel(comp: comp)
        )
        pushController(controller)
    }
}
