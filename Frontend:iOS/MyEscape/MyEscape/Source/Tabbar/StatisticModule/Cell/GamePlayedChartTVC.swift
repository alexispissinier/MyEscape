//
//  GamePlayedChartTVC.swift
//  MyEscape
//
//  Created by Kshitij on 9/13/24.
//

import UIKit
import Charts
class GamePlayedChartTVC: UITableViewCell, CardTableViewCell {
    
    @IBOutlet private weak var lblVictoryHeader: UILabel!
    @IBOutlet private weak var lblLossHeader: UILabel!
    @IBOutlet private weak var lblHeader: UILabel!

    @IBOutlet var chartView: LineChartView!
    @IBOutlet var outerView: UIView!
    
    var lineChartValues: [[CGFloat]] = []
    // Initialize empty arrays for x values, wins, and losses
    
    var shouldHideData: Bool = false
    override func awakeFromNib() {
        super.awakeFromNib()
        self.lblVictoryHeader.text = "victories"~
        self.lblLossHeader.text = "losses"~
        self.lblHeader.text = "games_played_per_month"~
        // Initialization code
    }
    override func draw(_ rect: CGRect) {
        outerView.borderWidth = 1.0
        outerView.borderColor = UIColor.appRed
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    func setup(with model: Any?) {
        guard let uiModel = model as? GamePlayedChartTVC.UiModel else { return }
        // Extract unique months and format as Nov-24
        var months: [String] = []
        var winsPerMonth: [String: Int] = [:]
        var lossesPerMonth: [String: Int] = [:]
        if let graphData = uiModel.arrOfRoomByDate{
            // Loop through graphData to extract unique months and aggregate wins and losses
            for data in graphData {
                if let month = data.date {
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "yyyy-MM" // input format
                    
                    if let date = dateFormatter.date(from: month) {
                        dateFormatter.dateFormat = "MMM-yy" // desired output format (e.g., "Nov-24")
                        let formattedMonth = dateFormatter.string(from: date)
                        
                        if !months.contains(formattedMonth) {
                            months.append(formattedMonth)
                        }
                        
                        // Aggregate wins and losses
                        winsPerMonth[formattedMonth, default: 0] += data.nbPlayedWin ?? 0
                        lossesPerMonth[formattedMonth, default: 0] += data.nbPlayedLost ?? 0
                    }
                }
            }
            // Sort months chronologically
            months.sort { month1, month2 in
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "MMM-yy"
                if let date1 = dateFormatter.date(from: month1), let date2 = dateFormatter.date(from: month2) {
                    return date1 < date2
                }
                return false
            }
            // Prepare data for wins and losses
            var wins: [ChartDataEntry] = []
            var losses: [ChartDataEntry] = []
            
            for (index, month) in months.enumerated() {
                // Add wins and losses for each month
                wins.append(ChartDataEntry(x: Double(index), y: Double(winsPerMonth[month] ?? 0)))
                losses.append(ChartDataEntry(x: Double(index), y: Double(lossesPerMonth[month] ?? 0)))
            }
            
            // Create datasets
            let winDataSet = LineChartDataSet(entries: wins, label: "Wins")
            winDataSet.colors = [UIColor.appRed]
            winDataSet.circleColors = [UIColor.appRed]
            winDataSet.valueColors = [NSUIColor.black]
            winDataSet.drawCirclesEnabled = true
            winDataSet.drawValuesEnabled = false
            winDataSet.circleRadius = 8.0
            winDataSet.mode = .cubicBezier
            
            let lossDataSet = LineChartDataSet(entries: losses, label: "Losses")
            lossDataSet.colors = [UIColor.hexStringToUIColor(hexStr: "FCDDEC")]
            lossDataSet.valueColors = [NSUIColor.black]
            lossDataSet.drawCirclesEnabled = true
            lossDataSet.circleColors = [UIColor.hexStringToUIColor(hexStr: "FCDDEC")]
            lossDataSet.drawValuesEnabled = false
            lossDataSet.circleRadius = 8.0
            lossDataSet.mode = .cubicBezier
            // Set data to the chart
            let chartData = LineChartData(dataSets: [winDataSet, lossDataSet])
            chartView.data = chartData
            
            // Increase the width of the lines
            winDataSet.lineWidth = 5.0  // Increase this value to make the line thicker
            lossDataSet.lineWidth = 5.0 // Increase this value to make the line thicker
            // Format X-Axis and Y-Axis
            chartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: months)
            chartView.xAxis.granularity = 1
            chartView.xAxis.labelRotationAngle = 45
            
            chartView.leftAxis.axisMinimum = 0
            chartView.leftAxis.axisMaximum = 5
            
            // Set Y-axis to be in multiples of 1
            chartView.leftAxis.granularity = 1
            chartView.xAxis.granularity = 1
            
            // Disable grid lines behind the chart
            chartView.xAxis.drawGridLinesEnabled = false
            chartView.leftAxis.drawGridLinesEnabled = false
            
            // Remove axis markers behind the chart
            chartView.xAxis.drawAxisLineEnabled = false
            chartView.leftAxis.drawAxisLineEnabled = false
            
            // Disable the right axis
            chartView.rightAxis.enabled = false
            
            // Enable legend and set position at the top
            chartView.legend.enabled = false
            chartView.xAxis.labelCount = months.count
            chartView.xAxis.labelRotationAngle = 0 // Rotate labels for better visibility
            chartView.xAxis.labelFont = UIFont.systemFont(ofSize: 10)
            chartView.xAxis.labelPosition = .bottom
            
            // Increase the left and right padding to ensure labels are not cut off
            chartView.extraLeftOffset = 10 // Add space to the left of the chart
            chartView.extraRightOffset = 18 // Add space to the right of the chart
            
            chartView.setVisibleXRangeMaximum(5)
            chartView.setVisibleXRangeMinimum(3)
            
            // Refresh the chart after adding new data
            chartView.notifyDataSetChanged()
            chartView.dragEnabled = true
        }
        
    }
    
    func formatMonth(_ dateString: String) -> String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM" // Input format
        
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "MMMyy" // Output format, e.g., "Nov-24"
        
        if let date = inputFormatter.date(from: dateString) {
            return outputFormatter.string(from: date) // Convert to "Nov-24"
        }
        return dateString // Fallback if parsing fails
    }
}

extension GamePlayedChartTVC {
    struct UiModel {
        var arrOfRoomByDate: [GraphByDate]?
    }
}

