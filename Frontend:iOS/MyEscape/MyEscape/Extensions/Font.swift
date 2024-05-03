//
//  Font.swift
//  MyEscape
//
//  Created by Kshitij on 27/07/23.
//

import UIKit

extension UIFont {
    
    class func SourceSansProRegular(ofSize size: CGFloat) -> UIFont {
        return UIFont(name: FontNames.SourceSansProRegular, size: size)!
    }
    
    class func SourceSansProMedium(ofSize size: CGFloat) -> UIFont {
        return UIFont(name: FontNames.SourceSansProMedium, size: size)!
    }
    
    class func SourceSansProBold(ofSize size: CGFloat) -> UIFont {
        return UIFont(name: FontNames.SourceSansProBold, size: size)!
    }
}

struct FontNames {
    static let SourceSansProRegular = "SourceSansPro-Regular"
    static let SourceSansProMedium = "SourceSansPro-Semibold"
    static let SourceSansProBold = "SourceSansPro-Bold"
}
