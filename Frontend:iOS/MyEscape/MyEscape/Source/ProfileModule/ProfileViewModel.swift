//
//  ProfileViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/26/24.
//

import Foundation
import CommonData
import UIKit

protocol ProfileViewModelProtocol {
    var userName: String { get }
    var email: String { get }
    var image: String { get }
}

class ProfileViewModel: ProfileViewModelProtocol {
    var userName: String = ""
    var email: String = ""
    var image: String = ""
    
    init(userImage: String?, name: String?, email: String?) {
        self.image = userImage ?? ""
        self.userName = name ?? ""
        self.email = email ?? ""
    }
}
