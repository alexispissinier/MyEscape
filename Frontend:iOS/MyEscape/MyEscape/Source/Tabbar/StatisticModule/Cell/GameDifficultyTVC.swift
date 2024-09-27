//
//  GameDifficultyTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/27/24.
//

import UIKit

class GameDifficultyTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var pieChart : LambdaPieChart!
    @IBOutlet var outerView: UIView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    override func draw(_ rect: CGRect) {
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
        
        pieChart.lineWidth = 0.65
        pieChart.addChartData(data: [
            PieChartDataSet(percent: 20, colors: [UIColor.purpleishBlueThree,UIColor.brightLilac]),
            PieChartDataSet(percent: 20, colors: [UIColor.darkishPink,UIColor.lightSalmon]),
            PieChartDataSet(percent: 20, colors: [UIColor.dustyOrange,UIColor.lightMustard]),
            PieChartDataSet(percent: 0.5, colors: [UIColor.greenyBlue,UIColor.hospitalGreen])
            
        ])
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GameDifficultyTVC.UiModel else { return }
    
    }
}
extension GameDifficultyTVC {
    struct UiModel {
       
    }
}

