//
//  FavoriteListVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit

class FavoriteListVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
    }

}
extension FavoriteListVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        
        
        tableView.reloadCards(for: sections)
    }
}
