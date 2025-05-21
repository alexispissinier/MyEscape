//
//  MessageToast.swift
//  MyEscape
//
//  Created by Kshitij on 8/9/23.
//

import Foundation
import UIKit
class MessageToast: NSObject {
    static let sharedInstance = MessageToast()

    func showToast(message: String, imageName: String? = nil) {
        let toastView = UIView()
        if imageName == nil{
            toastView.frame = CGRect(x: 0, y: 0, width: 200, height: 88)
        }else{
            toastView.frame = CGRect(x: 0, y: 0, width: 200, height: 150)
        }
        toastView.backgroundColor = UIColor.appRed.withAlphaComponent(0.9)
        toastView.clipsToBounds = true
        toastView.layer.cornerRadius = 8
        let vc = UIApplication.topViewController()
        toastView.center = CGPoint(x: (vc?.view.frame.size.width ?? 1)  / 2,
                                   y: (vc?.view.frame.size.height ?? 1) / 2)
        
        let label = UILabel()
        let icon = UIImageView()
        icon.tintColor = UIColor.white
        if imageName == nil{
            label.frame = CGRect(x: 5, y: 0, width: 190, height: 88)
        }else{
            icon.frame = CGRect(x: (toastView.width/2 - 35), y: 10, width: 70, height: 70)
            label.frame = CGRect(x: 5, y: 85, width: 190, height: 65)
            icon.contentMode = .scaleAspectFill
            icon.image = UIImage.init(named: "\(imageName ?? "")")
        }
        label.font = UIFont(name: FontNames.SourceSansProBold, size: 20)
        label.textAlignment = .center
        label.text = message
        label.numberOfLines = 2
        label.textColor = .white
        toastView.addSubview(label)
        if imageName != nil{
            toastView.addSubview(icon)
        }
        toastView.alpha = 0.0
        vc?.view.addSubview(toastView)
        
        UIView.animate(withDuration: 0.25) { () -> Void in
            toastView.alpha = 1.0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            UIView.animate(withDuration: 0.5, delay: 0.0, options: UIView.AnimationOptions.curveLinear, animations: {
                toastView.alpha = 0.0
            }) { _ in
                toastView.removeFromSuperview()
            }

        }
    }
}
