//
//  FilterManager.swift
//  MyEscape
//
//  Created by Kshitij on 20/03/24.
//

import Foundation

class FilterManager: NSObject {
    
    static var sharedInstance: FilterManager = FilterManager()
    
    var filterArray = [filterItem]()
    
    func resetFilters() {
        filterArray = [filterItem(heading: "Theme"~, items: [FilterSelection(title: "Investigation"~, selected: false),FilterSelection(title: "Science"~, selected: false), FilterSelection(title: "Horror"~, selected: false), FilterSelection(title: "Adventure"~, selected: false), FilterSelection(title: "Burglary"~, selected: false), FilterSelection(title: "Series / Film"~, selected: false)]),
        
                       filterItem(heading: "Difficulty"~, items: [FilterSelection(title: DifficultyEnum.Expert.displayTitle, selected: false),FilterSelection(title: DifficultyEnum.Hard.displayTitle, selected: false), FilterSelection(title: DifficultyEnum.Medium.displayTitle, selected: false), FilterSelection(title: DifficultyEnum.Easy.displayTitle, selected: false)]),
                       
                       filterItem(heading: "Minimum number of players"~, items: [FilterSelection(title: "2 \("joueurs"~)", selected: false),FilterSelection(title: "3-4 \("joueurs"~)", selected: false), FilterSelection(title: "6+ \("joueurs"~)", selected: false)]),
                       
                       filterItem(heading: "Age minimum"~, items: [FilterSelection(title: "14 \("years"~)", selected: false),FilterSelection(title: "15 \("years"~)", selected: false)])
        ]
    }
    
    func getFilterStringArray()->[String] {
        var arrStrs = filterArray.flatMap { ob in
            ob.items
        }.compactMap { obSelect in
            if obSelect.selected {
                return obSelect.title
            } else {
                return nil
            }
        }
        
        return arrStrs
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
