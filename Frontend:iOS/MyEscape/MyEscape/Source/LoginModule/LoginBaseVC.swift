//
//  LoginBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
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
                        Router.setInitialController()
                    case .failure(let error):
                        print("Failed with: \(error)")
                    }
                }
        }

        func logout() {
            Auth0
                .webAuth()
                .clearSession { result in
                    switch result {
                    case .success:
                        print("success")
                    case .failure(let error):
                        print("Failed with: \(error)")
                    }
                }
        }
}
