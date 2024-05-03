//
//  FilterManager.swift
//  MyEscape
//
//  Created by Kshitij on 20/03/24.
//

import Foundation

class FilterManager: NSObject {
    
    static var sharedInstance: FilterManager = FilterManager()
    
    var minimumAgeFinal: Int = 0
    var maxPriceFinal: Int = 150
    var numberOfPlayersFinal: Int = 1
    
    var arrSelectedDifficultyFinal: [DifficultyEnum] = [DifficultyEnum]()
    var arrSelectedThemeFinal = [ThemeCustom]()
    
    var minimumAge: Int = 0
    var maxPrice: Int = 150
    var numberOfPlayers: Int = 0
    var arrDifficulty: [DifficultyEnum] = [DifficultyEnum]()//[DifficultyEnum.Easy, DifficultyEnum.Medium, DifficultyEnum.Hard, DifficultyEnum.Expert, DifficultyEnum.unrated]
    var arrTheme = [ThemeCustom]()
    
    var arrSelectedDifficulty: [DifficultyEnum] = [DifficultyEnum]()
    var arrSelectedTheme = [ThemeCustom]()
    
    func resetFilters() {
        minimumAge = 0
        maxPrice = 150
        numberOfPlayers = 1
        arrDifficulty = []
        arrTheme = []
    }
    
    func applyFilter() {
        minimumAgeFinal = minimumAge
        maxPriceFinal = maxPrice
        numberOfPlayersFinal = numberOfPlayers
        arrSelectedDifficultyFinal = arrSelectedDifficulty
        arrSelectedThemeFinal = arrSelectedTheme
    }
    
    func initializeFilter() {
        minimumAge = minimumAgeFinal
        maxPrice = maxPriceFinal
        numberOfPlayers = numberOfPlayersFinal
        arrSelectedDifficulty = arrSelectedDifficultyFinal
        arrSelectedTheme = arrSelectedThemeFinal
    }
    
    func makeSearchStringFromFilters() -> String? {
        var strFilter = ""
        
        if arrSelectedDifficultyFinal.count > 0 {
            strFilter.append(", ")
            
            for (index, obj) in arrSelectedDifficultyFinal.enumerated() {
                if index == 0 {
                    strFilter.append("Difficulty eq '\(obj.rawValue)'")
                } else {
                    strFilter.append(" or Difficulty eq '\(obj.rawValue)'")
                }
                
            }
            
        }
        
        if arrSelectedThemeFinal.count > 0 {
            strFilter.append(", themes/any(theme: ")
            
            for (index, obj) in arrSelectedThemeFinal.enumerated() {
                if index == 0 {
                    strFilter.append("theme/Theme eq '\(obj.theme ?? "")'")
                } else {
                    strFilter.append(" or theme/Theme eq '\(obj.theme ?? "")'")
                }
                
            }
            strFilter.append(")")
            
        }
        
        if maxPriceFinal < 150 {
            strFilter.append(", PriceMax ge \(maxPriceFinal)")
        }
        
        if minimumAgeFinal > 0 {
            strFilter.append(", MinAge ge \(minimumAgeFinal)")
        }
        
        
        if numberOfPlayersFinal > 1 {
            strFilter.append(", MinPlayers ge \(numberOfPlayersFinal)")
        }
        
       
        
        
        return strFilter
    }
    
}

class filterItem: NSObject {
    var heading: String
    var items = [FilterSelection]()
    
    init(heading: String, items: [FilterSelection] = [FilterSelection]()) {
        self.heading = heading
        self.items = items
    }
}

class FilterSelection: NSObject {
  var title: String
  var selected: Bool!

  init(title: String, selected: Bool) {
    self.title = title
    self.selected = selected
  }
}
