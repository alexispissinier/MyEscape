//
//  GameDifficultyTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/27/24.
//

import UIKit

class GameDifficultyTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var pieChart : LambdaPieChart!
    @IBOutlet var collView: UICollectionView!
    @IBOutlet private weak var lblHeader: UILabel!

    @IBOutlet var outerView: UIView!
    var arrDiffs = [GraphByDifficulty]()
    var arrOfData = [PieChartDataSet]()
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collView.registerCell(type: DifficultyGraphColorCVC.self)
        collView.delegate = self
        collView.dataSource = self
        self.lblHeader.text = "games_played_per_difficulty"~
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    override func draw(_ rect: CGRect) {
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
        pieChart.lineWidth = 0.65
        if arrOfData.count > 0{
            pieChart.addChartData(data: arrOfData)
        }

    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GameDifficultyTVC.UiModel else { return }
        if let arrOfDifficulties = uiModel.arrDiff{
            arrOfDifficulties.forEach { obj in
                arrOfData.append(PieChartDataSet(percent: (Double((obj.nbPlayed ?? 1))/Double(uiModel.totalGames)), colors: [((DifficultyEnum.init(rawValue: obj.Difficulty ?? "0"))?.difficultyColor ?? UIColor.appRed) , ((DifficultyEnum.init(rawValue: obj.Difficulty ?? "0"))?.difficultyColor ?? UIColor.appRed)]))
            }
            self.arrDiffs = arrOfDifficulties
            self.collView.reloadData()
        }
    }
}
extension GameDifficultyTVC {
    struct UiModel {
        var arrDiff: [GraphByDifficulty]?
        var totalGames: Double
    }
}

extension GameDifficultyTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        arrDiffs.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: DifficultyGraphColorCVC.self, for: indexPath)
        let obj = arrDiffs[indexPath.item]
        let colorObj = DifficultyEnum.init(rawValue: obj.Difficulty ?? "0")
        cell.lblDifficulty.text =  colorObj?.displayTitle~
        cell.vwColor.backgroundColor = colorObj?.difficultyColor
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 80, height: 32)
    }
}
