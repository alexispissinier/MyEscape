//
//  LoginBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
import CommonData
class LoginBaseVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnLoginPressed(_ sender: Any) {
        login()
    }
}
extension LoginBaseVC{
    func login() {
            Auth0
                .webAuth()
                .start { result in
                    switch result {
                    case .success(let credentials):
                        UserDefaults.standard.setValue(true, forKey: "isLoggedIn")
                        let userCred = UserCred.init(accessToken: credentials.accessToken, tokenType: credentials.tokenType, idToken: credentials.idToken,  refreshToken: credentials.refreshToken, expiresIn: credentials.expiresIn,  scope: credentials.scope, recoveryCode: credentials.recoveryCode)
                        LocalStorage.updateUserCred(userCred)
                        DispatchQueue.main.async {
                            Router.setInitialController()
                        }
                    case .failure(let error):
//                        UserDefaults.standard.setValue(true, forKey: "isLoggedIn")
//                        Router.setInitialController()

                        print("Failed with: \(error)")
                    }
                }
        }
}
