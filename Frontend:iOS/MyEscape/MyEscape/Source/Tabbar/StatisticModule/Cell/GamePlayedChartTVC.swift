//
//  GamePlayedChartTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/13/24.
//

import UIKit
import DPCharts
class GamePlayedChartTVC: UITableViewCell, CardTableViewCell, DPLineChartViewDataSource {
    
    
    @IBOutlet var lineChartView: DPLineChartView!
    @IBOutlet var outerView: UIView!

    var lineChartValues: [[CGFloat]] = []

    var shouldHideData: Bool = false
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func draw(_ rect: CGRect) {
        // LINECHART
        lineChartValues = [
            (0..<20).map { _ in .random(in: 20...100) },
            (0..<20).map { _ in .random(in: 20...100) }
        ]
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
        lineChartView.datasource = self
        lineChartView.bezierCurveEnabled = true
        lineChartView.areaEnabled = false
        lineChartView.xAxisTitle = ""
        lineChartView.yAxisInverted = false
        lineChartView.yAxisMarkersWidthRetained = true
        lineChartView.yAxisTitle = ""
//        chartView.legend = l
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GamePlayedChartTVC.UiModel else { return }
    
    }
    
}
extension GamePlayedChartTVC{
    func numberOfLines(_ lineChartView: DPCharts.DPLineChartView) -> Int {
        return lineChartValues.count
    }
    
    func numberOfPoints(_ lineChartView: DPCharts.DPLineChartView) -> Int {
        return lineChartValues.first?.count ?? 0
    }
    
    func lineChartView(_ lineChartView: DPCharts.DPLineChartView, valueForLineAtIndex lineIndex: Int, forPointAtIndex index: Int) -> CGFloat {
        return lineChartValues[lineIndex][index]
    }
    
    func lineChartView(_ lineChartView: DPCharts.DPLineChartView, colorForLineAtIndex lineIndex: Int) -> UIColor {
        return UIColor.appRed
    }
    
    func lineChartView(_ lineChartView: DPCharts.DPLineChartView, widthForLineAtIndex lineIndex: Int) -> CGFloat {
        return 2.0
    }
    
    func lineChartView(_ lineChartView: DPCharts.DPLineChartView, xAxisLabelAtIndex index: Int) -> String? {
        if let scalar = UnicodeScalar(index + Int(("A" as UnicodeScalar).value)) {
            return String(Character(scalar))
        }
        return "\(index)"
    }
    
    func lineChartView(_ lineChartView: DPCharts.DPLineChartView, yAxisLabelAtIndex index: Int, for value: CGFloat) -> String? {
        return ""
    }
}
extension GamePlayedChartTVC {
    struct UiModel {
       
    }
}

