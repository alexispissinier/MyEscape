//
//  AddRoomNameTVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class GameStatsTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet private weak var lblTotalTime: UILabel!
    @IBOutlet private weak var lblFavTheme: UILabel!
    @IBOutlet private weak var lblWinSeries: UILabel!
    @IBOutlet private weak var lblCurrentWinSeries: UILabel!
    @IBOutlet private weak var lblNbTeammate: UILabel!
    @IBOutlet private weak var lblDifficulty: UILabel!

    @IBOutlet private weak var lblTotalTimeHeader: UILabel!
    @IBOutlet private weak var lblFavThemeHeader: UILabel!
    @IBOutlet private weak var lblWinSeriesHeader: UILabel!
    @IBOutlet private weak var lblCurrentWinSeriesHeader: UILabel!
    @IBOutlet private weak var lblNbTeammateHeader: UILabel!
    @IBOutlet private weak var lblDifficultyHeader: UILabel!
    
    @IBOutlet private weak var lblMainHeader: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        self.lblMainHeader.text = "game"~
        self.lblDifficultyHeader.text = "preferred_difficulty"~
        self.lblFavThemeHeader.text = "favorite_theme"~
        self.lblTotalTimeHeader.text = "time_played"~
        self.lblWinSeriesHeader.text = "win_streak"~
        self.lblNbTeammateHeader.text = "teammates"~
        self.lblCurrentWinSeriesHeader.text = "current_streak"~
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? GameStatsTVC.UiModel else { return }
        lblTotalTime.text = "\(uiModel.totalTime)min"
        lblFavTheme.text = uiModel.favTheme
        lblWinSeries.text = uiModel.winSeries
        lblCurrentWinSeries.text = uiModel.currentWinSeries
        lblNbTeammate.text = uiModel.nbTeammate
        lblDifficulty.text = (DifficultyEnum(rawValue: uiModel.difficulty)?.displayTitle ?? "n/a") 
    
    }
    
}
extension GameStatsTVC {
    struct UiModel {
        var totalTime: String
        var favTheme: String
        var winSeries: String
        var currentWinSeries: String
        var nbTeammate: String
        var difficulty: String
    }
}

