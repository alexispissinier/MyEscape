//
//  PaddedTextField.swift
//  MyEscape
//
//  Created by Kshitij on 31/07/23.
//

import Foundation
import UIKit

class PaddedTextField: UITextField {
    private var padding = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
    var bgColor: UIColor? {
        didSet {
            setupUI()
        }
    }
    
    var onTextChangeAction: ((String?) -> Void)?
    var onRightViewAction: (() -> Void)?
    
    override var text: String? {
        didSet {
            onTextChangeAction?(text)
        }
    }
    
    // MARK: - UITextField Overrides
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupUI()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    override open func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    private func setPlaceholderColor(_ color: UIColor, placeholder: String) {
        attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [NSAttributedString.Key.foregroundColor: color]
        )
    }
    
    func setLeftImage(image: UIImage?, width:CGFloat = 25)  {
        guard let img=image else {return}
        let totalWidth = width+10
        let viewLeftImage = UIView.init(frame: CGRect(x: 0, y: 0, width: totalWidth, height: self.frame.size.height))
        
        let left: UIImageView = UIImageView(frame: CGRect(x: 5.0, y: 0, width: width, height: self.frame.size.height))
        left.image = img
        left.clipsToBounds=true
        left.contentMode = .center
        padding.left = totalWidth
        leftViewMode = .always
        viewLeftImage.addSubview(left)
        self.leftView = viewLeftImage
        
    }
    
    func setRightImage(image: UIImage?, width:CGFloat = 25 )  {
        guard let img=image else {return}
        let totalWidth = width+10
        let viewLeftImage = UIView.init(frame: CGRect(x: 0, y: 0, width: totalWidth, height: self.frame.size.height))
        
        let right: UIButton = UIButton(frame: CGRect(x: 5.0, y: 0, width: width, height: self.frame.size.height))
        right.setImage(img, for: .normal)
        right.clipsToBounds=true
        right.addTarget(self, action: #selector(self.rightViewTap), for: .touchUpInside)
        right.addTarget(self, action: #selector(self.rightViewTap), for: .touchUpInside)
        
        padding.right = totalWidth
        rightViewMode = .always
        viewLeftImage.addSubview(right)
        
        self.rightView = viewLeftImage
    }
    @objc func rightViewTap() {
        onRightViewAction?()
    }
    @objc func clearTextField(sender : AnyObject) {
        self.text = ""
        self.rightView = nil
    }
    
    // MARK: - Private Helper Methods
    
    private func setupUI() {
        setPlaceholderColor(.white.withAlphaComponent(0.6), placeholder: placeholder ?? "")
        if let color = bgColor {
            backgroundColor = color
        } else {
            backgroundColor = .white.withAlphaComponent(0.10)
        }
        roundedCorner(radius: 8)
    }
}

class TimePickerTextField: PaddedTextField {
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupPicker()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupPicker()
    }
    
    let timePicker = UIDatePicker()
    let toolbar = UIToolbar()
    
    func setupPicker() {
        configureTimePicker()
        configureToolbar()
        
        inputView = timePicker
        inputAccessoryView = toolbar
    }
    func configureTimePicker() {
        timePicker.preferredDatePickerStyle = .wheels
        timePicker.datePickerMode = .time
        timePicker.minuteInterval = 15
        timePicker.addTarget(self, action: #selector(handleTimePickerChange), for: .valueChanged)
        timePicker.date = Date()
    }
    
    func configureToolbar() {
        toolbar.barStyle = .default
        toolbar.isTranslucent = true
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonTapped))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        toolbar.setItems([spaceButton, doneButton], animated: false)
    }
    
    @objc func handleTimePickerChange() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        text = dateFormatter.string(from: timePicker.date)
    }
    
    @objc func doneButtonTapped() {
        resignFirstResponder()
        if text == nil || text?.isEmpty == true {
            handleTimePickerChange()
        }
    }
}

class CustomPickerTextField: PaddedTextField {
    
    private let pickerView = UIPickerView()
    
    var pickerData: [String] = [] {
        didSet {
            pickerView.reloadAllComponents()
            pickerView.selectRow(0, inComponent: 0, animated: true)
        }
    }
    func selectRowAt(_ index: Int) {
        pickerView.selectRow(index, inComponent: 0, animated: false)
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setup()
    }
    
    private func setup() {
        pickerView.delegate = self
        pickerView.dataSource = self
        
        // Create a toolbar with a "Done" button to dismiss the picker
        let toolbar = UIToolbar()
        toolbar.barStyle = .default
        toolbar.isTranslucent = true
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonTapped))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        toolbar.setItems([spaceButton, doneButton], animated: false)
        
        self.inputView = pickerView
        self.inputAccessoryView = toolbar
    }
    
    @objc private func doneButtonTapped() {
        self.resignFirstResponder()
        if text == nil || text?.isEmpty == true {
            let row = pickerView.selectedRow(inComponent: 0)
            text = pickerData[row]
        }
    }
}

extension CustomPickerTextField: UIPickerViewDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return pickerData.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return pickerData[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        self.text = pickerData[row]
    }
}
