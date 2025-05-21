//
//  UIViewController+AlertView.swift
//  StarterBoilerplate
//
//  Created by Seyhun Akyürek on 16/09/2019.
//  Copyright © 2019 Seyhun Akyürek. All rights reserved.
//

import UIKit

extension UIViewController {
    func presentAlertWithTitle(title: String = "", message: String, options: String..., completion: @escaping (Int) -> Void) {
           let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
           for (index, option) in options.enumerated() {
               alertController.addAction(UIAlertAction.init(title: option, style: .default, handler: { (action) in
                   completion(index)
               }))
           }
           self.present(alertController, animated: true, completion: nil)
       }
}

extension UIViewController {
    /**
     returns true only if the viewcontroller is presented.
     */
    var isModal: Bool {
        if let index = navigationController?.viewControllers.firstIndex(of: self), index > 0 {
            return false
        } else if presentingViewController != nil {
            if let parent = parent, !(parent is UINavigationController || parent is UITabBarController) {
                return false
            }
            return true
        } else if let navController = navigationController, navController.presentingViewController?.presentedViewController == navController {
            return true
        } else if tabBarController?.presentingViewController is UITabBarController {
            return true
        }
        return false
    }
    
    @IBAction func popBack(_ sender: AnyObject) {
        if isModal{
            dismiss(animated: true)
        }else{
            navigationController?.popViewController(animated: true)
        }
    }
}

extension UIViewController {
    public func showSkeletonView(configurations: [SkeletonContainerView.Configuration]) {
        hideSkeletonView()
        let containerView = SkeletonContainerView(
            frame: UIScreen.main.bounds,
            configurations: configurations
        )
        view.addSubview(containerView)
    }

    public func hideSkeletonView() {
        for view in view.subviews where view is SkeletonContainerView {
            view.removeFromSuperview()
        }
    }
}

extension UIView {
    public func showSkeletonView(configurations: [SkeletonContainerView.Configuration]) {
        hideSkeletonView()
        let containerView = SkeletonContainerView(
            frame: self.bounds,
            backgroundColor: UIColor.white,
            configurations: configurations
        )
        self.addSubview(containerView)
    }

    public func hideSkeletonView() {
        for view in self.subviews where view is SkeletonContainerView {
            view.removeFromSuperview()
        }
    }
}
