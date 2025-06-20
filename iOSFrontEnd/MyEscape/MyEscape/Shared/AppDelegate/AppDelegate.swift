//
//  AppDelegate.swift
//  MyEscape
//
//  Created by Kshitij on 1/10/24.
//

import UIKit
import GoogleMaps
import CommonData
import ProgressHUD

@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        CommonData.initialize(with: AppConfig.baseURL)//AppConstant.kBaseURL)
        GMSServices.provideAPIKey(Constants.LibraryKeys.GoogleAPIKey)
        ProgressHUD.colorBanner = .appRed
        ProgressHUD.colorBackground = .appRed
        ProgressHUD.colorAnimation = .appRed
        ProgressHUD.colorProgress = .appRed
        ProgressHUD.colorHUD = .appRed
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

