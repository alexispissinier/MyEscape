//
//  FilterSliderTVC.swift
//  MyEscape
//
//  Created by Kshitij on 30/04/24.
//

import UIKit
import iLabeledSeekSlider

class FilterSliderTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var slider: iLabeledSeekSlider!
    private var onSliderValueChanged: ((Int) -> Void)?
    var currentValue = 150
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        slider.unit = "€"
        slider.titleTextFont = UIFont.SourceSansProBold(ofSize: 0)
        slider.unitPosition = .back
        slider.limitValueIndicator = "Max"
        slider.minValue = 0
        slider.maxValue = 150
        slider.defaultValue = 150
        slider.slidingInterval = 1
        slider.activeTrackColor = UIColor.appRed
        slider.inactiveTrackColor = UIColor.gray
        slider.thumbSliderRadius = 12
        slider.thumbSliderBackgroundColor = UIColor.appRed
        slider.rangeValueTextFont = UIFont.SourceSansProBold(ofSize: 15)
        slider.titleTextColor = UIColor.hexStringToUIColor(hexStr: "1E1E1E")
        slider.rangeValueTextColor = UIColor.black
        slider.bubbleStrokeWidth = 2
        slider.bubbleCornerRadius = 5
        slider.bubbleValueTextFont = UIFont.SourceSansProMedium(ofSize: 15)
        slider.bubbleOutlineColor = UIColor.hexStringToUIColor(hexStr: "1E1E1E")
        slider.bubbleValueTextColor = UIColor.hexStringToUIColor(hexStr: "1E1E1E")
        slider.vibrateOnLimitReached = true
        slider.allowLimitValueBypass = false
        slider.isDisabled = false

        
        slider.onValueChanged = {[weak self] value in
            print("Slider value: \(value)")
            self?.currentValue = value
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                // your code here
                if self?.currentValue == self?.slider.currentValue {
                    self?.onSliderValueChanged?(self?.currentValue ?? 150)
                }
            }
        }
        
    }
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func sliderValueChnaged(_ sender: UISlider) {
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? FilterSliderTVC.UiModel else { return }
        
      //  slider.value = uiModel.sliderValue ?? 0.0
        slider.defaultValue = uiModel.sliderValue
        currentValue = uiModel.sliderValue
        self.onSliderValueChanged = uiModel.onSliderValueChanged
    }
    
}
extension FilterSliderTVC {
    struct UiModel {
        var sliderValue: Int
        var minValue: String
        var maxValue: String
        var onSliderValueChanged: ((Int) -> Void)?
    }
}
