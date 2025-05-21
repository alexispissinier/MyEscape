//
//  AddRoomNameTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class DisoveryStatsTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet private weak var lblNbCompany: UILabel!
    @IBOutlet private weak var lblTerritoryRate: UILabel!
    @IBOutlet private weak var lblNbDept: UILabel!
    @IBOutlet private weak var lblNbCity: UILabel!


    @IBOutlet private weak var lblNbCompanyHeader: UILabel!
    @IBOutlet private weak var lblTerritoryRateHeader: UILabel!
    @IBOutlet private weak var lblNbDeptHeader: UILabel!
    @IBOutlet private weak var lblNbCityHeader: UILabel!

    @IBOutlet private weak var lblMainHeader: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? DisoveryStatsTVC.UiModel else { return }
        lblNbCompany.text = uiModel.nbCompany
        lblTerritoryRate.text = "\(uiModel.territoryRate)%"
        lblNbDept.text = uiModel.nbDept
        lblNbCity.text = uiModel.nbCity
    
        self.lblNbCompanyHeader.text = "visited_locations"~
        self.lblTerritoryRateHeader.text = "escape_games_played"~
        self.lblNbDeptHeader.text = "regions"~
        self.lblNbCityHeader.text = "cities_visited"~
        self.lblMainHeader.text = "discoveries"~
    }
    
}
extension DisoveryStatsTVC {
    struct UiModel {
        var nbCompany: String
        var territoryRate: String
        var nbDept: String
        var nbCity: String
    }
}

