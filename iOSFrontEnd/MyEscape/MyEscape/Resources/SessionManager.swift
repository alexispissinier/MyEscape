//
//  SessionManager.swift
//  MyEscape
//
//  Created by Kshitij on 6/14/25.
//
import Foundation
import Auth0
import CommonData

class SessionManager {
    static let shared = SessionManager()

    private init() {}

    var isLoggedIn: Bool {
        return UserDefaults.standard.bool(forKey: "isLoggedIn")
    }

    var isGuest: Bool {
        return UserDefaults.standard.bool(forKey: "isGuest")
    }

    func login(with credentials: UserCred, controller: UIViewController) {
        UserDefaults.standard.setValue(true, forKey: "isLoggedIn")
        UserDefaults.standard.setValue(false, forKey: "isGuest")
        LocalStorage.updateUserCred(credentials)
        DispatchQueue.main.async {
            if controller.presentingViewController != nil {
                // Login screen was presented modally → dismiss self
                controller.dismiss(animated: true) {
                    Router.setInitialController()
                }
            } else {
                // Otherwise update root directly
                Router.setInitialController()
            }
        }
    }

    func continueAsGuest() {
        UserDefaults.standard.setValue(false, forKey: "isLoggedIn")
        UserDefaults.standard.setValue(true, forKey: "isGuest")
        Router.setInitialController()
    }

    func logout() {
        UserDefaults.standard.setValue(false, forKey: "isLoggedIn")
        UserDefaults.standard.setValue(false, forKey: "isGuest")
        LocalStorage.clear()
        Router.setInitialController()
    }

    func requireLogin(from controller: UIViewController) {
        let loginVC: LoginBaseVC = .create(with: .login)
        loginVC.modalPresentationStyle = .overFullScreen
        if controller.presentedViewController == nil {
            controller.present(loginVC, animated: true)
        }
    }
}
