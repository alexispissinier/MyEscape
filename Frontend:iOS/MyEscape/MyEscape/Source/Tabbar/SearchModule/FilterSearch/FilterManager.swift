//
//  FilterManager.swift
//  MyEscape
//
//  Created by Kshitij on 20/03/24.
//

import Foundation
import CommonData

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
        arrSelectedDifficulty = []
        arrSelectedTheme = []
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
            if strFilter.isEmpty {
                
            } else {
                strFilter.append(" and ")
            }
            
            for (index, obj) in arrSelectedDifficultyFinal.enumerated() {
                if index == 0 {
                    strFilter.append("Difficulty eq '\(obj.rawValue)'")
                } else {
                    strFilter.append(" or Difficulty eq '\(obj.rawValue)'")
                }
                
            }
            
        }
        
        if arrSelectedThemeFinal.count > 0 {
            if strFilter.isEmpty {
                strFilter.append("themes/any(theme: ")
            } else {
                strFilter.append(" and themes/any(theme: ")
            }
            
            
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
            if strFilter.isEmpty {
                strFilter.append("PriceMax ge \(maxPriceFinal)")
            } else {
                strFilter.append(" and PriceMax ge \(maxPriceFinal)")
            }
            
        }
        
        if minimumAgeFinal > 0 {
            if strFilter.isEmpty {
                strFilter.append("MinAge ge \(minimumAgeFinal)")
            } else {
                strFilter.append(" and MinAge ge \(minimumAgeFinal)")
            }
        }
        
        
        if numberOfPlayersFinal > 1 {
            if strFilter.isEmpty {
                strFilter.append("MinPlayers ge \(numberOfPlayersFinal)")
            } else {
                strFilter.append(" and MinPlayers ge \(numberOfPlayersFinal)")
            }
        }
        
       
        
        if strFilter.isEmpty {
            return nil
        }
        return strFilter
    }
    
    func makeSearchStringFromFiltersForNumbers() -> String? {
        var strFilter = ""
        
        if arrSelectedDifficulty.count > 0 {
            if strFilter.isEmpty {
                
            } else {
                strFilter.append(" and ")
            }
            
            for (index, obj) in arrSelectedDifficulty.enumerated() {
                if index == 0 {
                    strFilter.append("Difficulty eq '\(obj.rawValue)'")
                } else {
                    strFilter.append(" or Difficulty eq '\(obj.rawValue)'")
                }
                
            }
            
        }
        
        if arrSelectedTheme.count > 0 {
            if strFilter.isEmpty {
                strFilter.append("themes/any(theme: ")
            } else {
                strFilter.append(" and themes/any(theme: ")
            }
            
            
            for (index, obj) in arrSelectedTheme.enumerated() {
                if index == 0 {
                    strFilter.append("theme/Theme eq '\(obj.theme ?? "")'")
                } else {
                    strFilter.append(" or theme/Theme eq '\(obj.theme ?? "")'")
                }
                
            }
            strFilter.append(")")
            
        }
        
        if maxPrice < 150 {
            if strFilter.isEmpty {
                strFilter.append("PriceMax ge \(maxPrice)")
            } else {
                strFilter.append(" and PriceMax ge \(maxPrice)")
            }
            
        }
        
        if minimumAge > 0 {
            if strFilter.isEmpty {
                strFilter.append("MinAge ge \(minimumAge)")
            } else {
                strFilter.append(" and MinAge ge \(minimumAge)")
            }
        }
        
        
        if numberOfPlayers > 1 {
            if strFilter.isEmpty {
                strFilter.append("MinPlayers ge \(numberOfPlayers)")
            } else {
                strFilter.append(" and MinPlayers ge \(numberOfPlayers)")
            }
        }
        
       
        
        
        return strFilter
    }
    
    func makeSearchStringForSearchByName(strName : String) -> String? {
        var strFilter = ""
        
        if !strName.isEmpty {
            strFilter = ""//Need to be updated
        }
       
        
        if strFilter.isEmpty {
            return nil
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
