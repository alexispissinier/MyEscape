//
//  GamePlayedChartTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/13/24.
//

import UIKit

class GamePlayedChartTVC: UITableViewCell, CardTableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GamePlayedChartTVC.UiModel else { return }
        
    
    }
}
extension GamePlayedChartTVC {
    struct UiModel {
       
    }
}

