//
//  Router.swift
//  SuperMorning
//
//  Created by Kshitij on 23/07/23.
//

import UIKit
//import CommonData
class Router {
    private static let shared = Router()
    private var rootNavigationController: UINavigationController!

    private init() {
        rootNavigationController = .init()
    }

    static func launch(with window: UIWindow) {
        window.rootViewController = shared.rootNavigationController
        shared.rootNavigationController.isNavigationBarHidden = true
        window.makeKeyAndVisible()
    }

    static func setRootController(_ controller: UIViewController) {
        shared.rootNavigationController.viewControllers = [controller]
    }

    static func pushController(_ controller: UIViewController, animated: Bool = true) {
        shared.rootNavigationController.pushViewController(controller, animated: animated)
    }

    static func popController(animated: Bool = true) {
        shared.rootNavigationController.popViewController(animated: animated)
    }

    @discardableResult
    static func popToController<T: UIViewController>(_ type: T.Type, animated: Bool = true) -> T? {
        for controller in shared.rootNavigationController.viewControllers where controller is T {
            shared.rootNavigationController.popToViewController(controller, animated: animated)
            return controller as? T
        }
        return nil
    }

    static func removeControllerFromStack<T: UIViewController>(_ type: T.Type) {
        shared.rootNavigationController.viewControllers.removeAll { controller in
            controller is T
        }
//        for controller in shared.rootNavigationController.viewControllers where controller is T {
//            shared.rootNavigationController.viewControllers.re//remove(controller)
//        }
    }

    static func present(_ controller: UIViewController, animated: Bool = true) {
        shared.rootNavigationController.present(controller, animated: animated)
    }

    static func dismiss(_ animated: Bool = true, completion: (() -> Void)? = nil) {
        shared.rootNavigationController.dismiss(animated: animated, completion: completion)
    }
    
    static func setInitialController() {
        if SessionManager.shared.isLoggedIn || SessionManager.shared.isGuest {
            setTabbar()
        } else {
            showLoginController()
        }
    }

}
