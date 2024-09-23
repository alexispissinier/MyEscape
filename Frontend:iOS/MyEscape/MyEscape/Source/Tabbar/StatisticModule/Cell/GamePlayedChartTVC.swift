//
//  GamePlayedChartTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/13/24.
//

import UIKit
import DGCharts
class GamePlayedChartTVC: UITableViewCell, CardTableViewCell, ChartViewDelegate {
    @IBOutlet var chartView: LineChartView!
    @IBOutlet var outerView: UIView!

    let parties = ["Party A", "Party B", "Party C", "Party D", "Party E", "Party F",
                   "Party G", "Party H", "Party I", "Party J", "Party K", "Party L",
                   "Party M", "Party N", "Party O", "Party P", "Party Q", "Party R",
                   "Party S", "Party T", "Party U", "Party V", "Party W", "Party X",
                   "Party Y", "Party Z"]
    var shouldHideData: Bool = false
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func draw(_ rect: CGRect) {
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
        chartView.delegate = self
        
        chartView.chartDescription.enabled = false 
        chartView.leftAxis.enabled = false
        chartView.rightAxis.drawAxisLineEnabled = false
        chartView.xAxis.drawAxisLineEnabled = false
        
        chartView.drawBordersEnabled = false
        chartView.setScaleEnabled(false)

        let l = chartView.legend
        l.horizontalAlignment = .right
        l.verticalAlignment = .top
        l.orientation = .vertical
        l.drawInside = false
//        chartView.legend = l
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GamePlayedChartTVC.UiModel else { return }
        self.setDataCount(20, range: 100)
    
    }
    // TODO: Refine data creation
    func setDataCount(_ count: Int, range: UInt32) {
        let colors = ChartColorTemplates.vordiplom()[0...2]
        
        let block: (Int) -> ChartDataEntry = { (i) -> ChartDataEntry in
            let val = Double(arc4random_uniform(range) + 3)
            return ChartDataEntry(x: Double(i), y: val)
        }
        let dataSets = (0..<3).map { i -> LineChartDataSet in
            let yVals = (0..<count).map(block)
            let set = LineChartDataSet(entries: yVals, label: "DataSet \(i)")
            set.lineWidth = 2.5
            set.circleRadius = 4
            set.circleHoleRadius = 2
            set.mode = .cubicBezier
            return set
        }
        
        dataSets[0].lineDashLengths = [5, 5]
        
        let data = LineChartData(dataSets: dataSets)
        data.setValueFont(.systemFont(ofSize: 7, weight: .light))
        chartView.data = data
    }
}
extension GamePlayedChartTVC {
    struct UiModel {
       
    }
}

