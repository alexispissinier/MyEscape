//
//  EscapeTabbarVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit

class EscapeTabbarVC: UITabBarController {
    private var upperLineView = UIView()
    private let spacing: CGFloat = 0
    let homeTabNavigation: UINavigationController = .create(with: .escapeTabbar, identifier: "homeTabNavigation")
    let searchTabNavigation: UINavigationController = .create(with: .escapeTabbar, identifier: "searchTabNavigation")
    let statisticsTabNavigation: UINavigationController = .create(with: .escapeTabbar, identifier: "statisticsTabNavigation")
    let favoriteTabNavigation: UINavigationController = .create(with: .escapeTabbar, identifier: "favoriteTabNavigation")
    let addTabNavigation: UINavigationController = .create(with: .escapeTabbar, identifier: "addTabNavigation")
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.viewControllers = [homeTabNavigation, searchTabNavigation, addTabNavigation, statisticsTabNavigation, favoriteTabNavigation]
        setApperience()
        homeTabNavigation.hidesBottomBarWhenPushed = false
        delegate = self
        //        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        //            self.addTabbarIndicatorView(index: 0, isFirstTime: true)
        //        }
        self.updateTabNames()
        
    }
    func updateSearchViewController () {
        if let vc = self.searchTabNavigation.viewControllers.first as? SearchEscapeRoomVC {
            vc.refreshResults()
        }
    }
    func updateTabNames() {
        tabBar.items?[0].title = "Home"~
        tabBar.items?[1].title = "SearchTab"~
        tabBar.items?[3].title = "Stats"~
        tabBar.items?[4].title = "Favorite"~
    }
    @objc func reloadTabContent(_ notification: Notification) {
        //TODO: Need to revisit, potentially can make it send the controller type on the notification object and then handle it here.
        self.viewControllers = [homeTabNavigation, searchTabNavigation, addTabNavigation, statisticsTabNavigation, favoriteTabNavigation]
        if let intValue = notification.userInfo?["selectedIndex"] as? Int {
            if intValue == viewControllers?.count{
                self.selectedIndex = (viewControllers?.count ?? 1) - 1
            }else{
                self.selectedIndex = intValue
            }
        }
    }
    func addTabbarIndicatorView(index: Int, isFirstTime: Bool = false) {
        guard let tabView = tabBar.items?[index].value(forKey: "view") as? UIView else {
            return
        }
        if !isFirstTime { upperLineView.removeFromSuperview() }
        upperLineView = UIView(
            frame: CGRect(
                x: tabView.frame.minX,
                y: tabView.frame.minY,
                width: tabView.frame.size.width,
                height: 2
            )
        )
        upperLineView.backgroundColor = .white
        tabBar.addSubview(upperLineView)
    }
    
    private func setApperience() {
        if #available(iOS 15, *) {
            let tabBarAppearance = UITabBarAppearance()
            tabBarAppearance.backgroundColor = .tabbarBg
            tabBar.standardAppearance = tabBarAppearance
            tabBar.scrollEdgeAppearance = tabBarAppearance
        } else {
            tabBar.barTintColor = .tabbarBg
        }
    }
}

extension EscapeTabbarVC: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
        // Always allow Home and Search tabs
        if viewController === homeTabNavigation || viewController === searchTabNavigation {
            return true
        }
        
        // Handle Add Room tap (custom action)
        if viewController === addTabNavigation {
            if SessionManager.shared.isLoggedIn{
                Router.addEscapeRoom()
            } else {
                SessionManager.shared.requireLogin(from: self)
            }
            return false
        }
        
        // Restrict access to Stats and Favorites unless authorized
        if viewController === statisticsTabNavigation || viewController === favoriteTabNavigation {
            if SessionManager.shared.isLoggedIn {
                return true
            } else {
                SessionManager.shared.requireLogin(from: self)
                return false
            }
        }
        return true
    }
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        //        addTabbarIndicatorView(index: selectedIndex)
    }
}
