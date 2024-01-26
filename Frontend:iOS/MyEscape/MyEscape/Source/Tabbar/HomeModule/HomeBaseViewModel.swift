//
//  HomeBaseViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/26/24.
//

import Foundation
import CommonData
import JWTDecode
import CommonData
protocol HomeBaseViewModelProtocol {
    var userProfile: UserProfile? { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    func getProfileData()
}

class HomeBaseViewModel: HomeBaseViewModelProtocol {
    var userProfile: UserProfile? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    func getProfileData(){
        if let credentials = LocalStorage.cred{
            guard let jwt = try? decode(jwt: credentials.idToken),
                  let name = jwt["name"].string,
                  let email = jwt["email"].string,
                  let picture = jwt["picture"].string else { return }
            userProfile = UserProfile.init(fullName: name, email: email, image: picture)
            self.profileFetchSuccess.update(with: true)
        }
    }
}
