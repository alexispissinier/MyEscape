//
//  LoginBaseVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import Auth0
class LoginBaseVC: UIViewController {
    @IBOutlet private weak var btnContinue: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        self.btnContinue.setTitle("Continue"~, for: .normal)
        setupGuestButton()
    }

    private func setupGuestButton() {
        let guestButton = UIButton(type: .system)
        guestButton.setTitle("BrowseAsGuest"~, for: .normal)
        guestButton.addTarget(self, action: #selector(btnGuestPressed), for: .touchUpInside)
        guestButton.translatesAutoresizingMaskIntoConstraints = false
        guestButton.setTitleColor(.white, for: .normal)
        view.addSubview(guestButton)
        NSLayoutConstraint.activate([
            guestButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            guestButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10)
        ])
    }

    @IBAction func btnLoginPressed(_ sender: Any) {
        login()
    }

    @objc func btnGuestPressed() {
        SessionManager.shared.continueAsGuest()
        if self.presentingViewController != nil {
            self.dismiss(animated: true)
        } else {
            Router.setTabbar()
        }
    }
}
extension LoginBaseVC {
    func login() {
        Auth0
            .webAuth()
            .start { result in
                switch result {
                case .success(let credentials):
                    let userCred = UserCred(
                        accessToken: credentials.accessToken,
                        tokenType: credentials.tokenType,
                        idToken: credentials.idToken,
                        refreshToken: credentials.refreshToken,
                        expiresIn: credentials.expiresIn,
                        scope: credentials.scope,
                        recoveryCode: credentials.recoveryCode
                    )
                    
                    DispatchQueue.main.async {
                        SessionManager.shared.login(with: userCred, controller: self)
                    }

                case .failure(let error):
                    print("Login failed: \(error)")
                }
            }
    }
}
