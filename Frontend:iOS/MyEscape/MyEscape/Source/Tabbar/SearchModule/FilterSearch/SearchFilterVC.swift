//
//  SearchFilterVC.swift
//  MyEscape
//
//  Created by Kshitij on 19/03/24.
//

import UIKit

class SearchFilterVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    var handlerDismiss: (() -> Void)?
    var localFilterArray = [filterItem]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        localFilterArray = FilterManager.sharedInstance.filterArray
        self.loadCards()
        
    }
 
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.handlerDismiss?()
        self.dismiss(animated: true)
    }
    
    @IBAction func btnApplyPressed(_ sender: UIButton) {
        FilterManager.sharedInstance.filterArray = self.localFilterArray
        self.handlerDismiss?()
        self.dismiss(animated: true)
    }
}

extension SearchFilterVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        for (i, heading) in localFilterArray.enumerated() {
            sections.append(CardTableViewSection(
                SearchHeadingTVC.self,
                item: SearchHeadingTVC.UiModel(title: heading.heading)
            ))
            
            for (j, item) in heading.items.enumerated() {
                sections.append(CardTableViewSection(
                    SearchItemTVC.self,
                    item: SearchItemTVC.UiModel(title: item.title, isSelected: item.selected, onItemTapped: {
                        self.localFilterArray[i].items[j].selected = !self.localFilterArray[i].items[j].selected
                        
                        self.loadCards()
                    })
                ))
            }
        }
        
        tableView.reloadCards(for: sections)
    }
}
