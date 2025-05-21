//
//  ThemeCustom.swift
//  MyEscape
//
//  Created by Kshitij on 02/05/24.
//

import Foundation
import MyEscapeAPI
import CommonData

struct ThemeCustom {
    public var id: String?
    public var theme: String?
    
    init(obj : GetThemeQuery.Data.Themes.Item) {
        id = obj.id
        theme = obj.theme
    }
    
}
