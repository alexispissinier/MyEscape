//
//  FilterStepperTVC.swift
//  MyEscape
//
//  Created by Kshitij on 30/04/24.
//

import UIKit
//import KWStepper

class FilterStepperTVC: UITableViewCell, CardTableViewCell {

   // var stepper: KWStepper!

    var currentValue: Int = 0
    var minValue: Int = 0
    var maxValue: Int = 0
    @IBOutlet weak var countLabel: UILabel!
    @IBOutlet weak var decrementButton: UIButton!
    @IBOutlet weak var incrementButton: UIButton!
    
    private var onStepperValueChanged: ((Int) -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? FilterStepperTVC.UiModel else { return }
        
        currentValue = Int(uiModel.stepperValue ?? "0") ?? 0
        minValue = Int(uiModel.minValue)
        maxValue = Int(uiModel.maxValue)
        self.countLabel.text = uiModel.stepperValue
        self.onStepperValueChanged = uiModel.onStepperValueChanged
    }
    
    @IBAction func incrementBtnTapped(_ sender: UIButton) {
        if currentValue >= maxValue {
            
        } else {
            currentValue += 1
            self.onStepperValueChanged?(currentValue)
        }
        self.countLabel.text = "\(currentValue)"
        
    }
    
    @IBAction func decrementBtnTapped(_ sender: UIButton) {
        if currentValue <= minValue {
            
        } else {
            currentValue -= 1
            self.onStepperValueChanged?(currentValue)
        }
        self.countLabel.text = "\(currentValue)"
        
    }
    
}
extension FilterStepperTVC {
    struct UiModel {
        var stepperValue: String?
        var minValue: Double
        var maxValue: Double
        var onStepperValueChanged: ((Int) -> Void)?
    }
}

