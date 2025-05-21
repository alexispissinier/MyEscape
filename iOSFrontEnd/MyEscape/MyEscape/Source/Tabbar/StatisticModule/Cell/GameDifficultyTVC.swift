//
//  GameDifficultyTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/27/24.
//

import UIKit
import Charts
struct GameDifficultyData {
    var value: Double
    var label: String
    var textValue: String
}


class GameDifficultyTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var pieChartView : PieChartView!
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
        // Set initial center text to total games
        pieChartView.centerText = "Total: 0"  // Will be updated later with actual totalGames
        configurePieChartView()
    }
    func configurePieChartView() {
        pieChartView.chartDescription.enabled = false
        pieChartView.drawEntryLabelsEnabled = false
        pieChartView.legend.enabled = false
        pieChartView.holeRadiusPercent = 0.5
        pieChartView.transparentCircleRadiusPercent = 0.6
        pieChartView.rotationEnabled = false
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    override func draw(_ rect: CGRect) {
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? GameDifficultyTVC.UiModel else { return }
        
        // Populate arrDiffs with data
        arrDiffs = uiModel.arrDiff ?? []
        
        // Create entries for the pie chart
        let entries: [PieChartDataEntry] = arrDiffs.map { obj in
            // Use the game count (nbPlayed) as the value for each slice
            return PieChartDataEntry(value: Double(obj.nbPlayed ?? 0), label: obj.Difficulty)
        }
        
        // Ensure colors are dynamically calculated and non-nil
        let colors: [UIColor] = arrDiffs.compactMap {
            DifficultyEnum(rawValue: $0.Difficulty ?? "0")?.difficultyColor ?? UIColor.appRed
        }
        
        // Create PieChartDataSet using the entries (game count as value)
        let dataSet = PieChartDataSet(entries: entries, label: "Game Difficulty")
        dataSet.colors = colors
        dataSet.sliceSpace = 2.0 // Set space between slices
        dataSet.valueTextColor = .white // Initially hide the value text on the slices
        dataSet.valueFont = UIFont.boldSystemFont(ofSize: 15)
        
        // Set the custom formatter for the slices
        let valueFormatter = PieChartValueFormatter(arrDiffs: arrDiffs)
        dataSet.valueFormatter = valueFormatter
        
        // Create PieChartData from the dataset
        let pieData = PieChartData(dataSet: dataSet)
        
        // Assign PieChartData to PieChartView
        pieChartView.data = pieData
        
        // Set the initial total games in the center
        if arrDiffs.count > 0{
            pieChartView.centerText = "Total: \(Int(uiModel.totalGames))"
        }
        
//        // Find the largest slice index
//        let largestValue = entries.max { $0.value < $1.value }
//        if let largestIndex = entries.firstIndex(of: largestValue!) {
//            // Highlight the largest slice
//            pieChartView.highlightValue(x: Double(largestIndex), dataSetIndex: 0)
//        }
        // Reload collection view with updated data
        collView.reloadData()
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

class PieChartValueFormatter: NSObject, ValueFormatter {
    var arrDiffs: [GraphByDifficulty]
    
    init(arrDiffs: [GraphByDifficulty]) {
        self.arrDiffs = arrDiffs
    }
    
    func stringForValue(_ value: Double, entry: ChartDataEntry, dataSetIndex: Int, viewPortHandler: ViewPortHandler?) -> String {
        // Ensure entry is a PieChartDataEntry
        guard let entry = entry as? PieChartDataEntry else {
            return ""
        }
        
        // Find the corresponding GraphByDifficulty object based on the value
        if let index = arrDiffs.firstIndex(where: { Double($0.nbPlayed ?? 0) == entry.value }) {
            let obj = arrDiffs[index]
            return "\(obj.nbPlayed ?? 0)"  // Custom text for each slice
        }
        
        return ""
    }
}
