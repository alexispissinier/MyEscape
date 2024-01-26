//
//  Router+Company.swift
//  MyEscape
//
//  Created by Kshitij on 24/01/24.
//

import Foundation
import UIKit

extension Router {
    static func showCompanyDetail() {
        let controller: CompanyDetailVC = .create(with: .company)
        pushController(controller)
    }
}
