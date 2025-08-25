//
//  DatePickerViewController.swift
//  PickersMenusActions
//
//  Created by Kshitij.
//

import UIKit

class DatePickerViewController: UIViewController {

    var datePicker: UIDatePicker?
    var vwBg = UIView()
    var btnBg = UIButton()
    var btnDone = UIButton()
    var datePickerConstraints = [NSLayoutConstraint]()
    var onDateSelected: ((Date) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        vwBg.frame = CGRect(x: 10, y: (UIScreen.main.bounds.height/2)-200, width: UIScreen.main.bounds.width-20, height: 450)
        vwBg.backgroundColor = .hexStringToUIColor(hexStr: "F8F8F9")
        vwBg.cornerRadius = 12
        vwBg.clipsToBounds = true
        
        btnBg.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        btnBg.backgroundColor = .clear
        btnBg.addTarget(self, action: #selector(btnTappedBG), for: .valueChanged)
        self.view.addSubview(vwBg)
        
        btnDone.frame = CGRect(x: UIScreen.main.bounds.width-120, y: 400, width: 80 , height: 40)
        btnDone.titleLabel?.font = .SourceSansProBold(ofSize: 18)
        btnDone.setTitle("Done"~, for: .normal)
        btnDone.contentHorizontalAlignment = .right
        btnDone.setTitleColor(.appRed, for: .normal)
        btnDone.backgroundColor = .clear
        btnDone.clipsToBounds = true
        btnDone.addTarget(self, action: #selector(btnDonePressed), for: .touchUpInside)
        vwBg.addSubview(btnDone)
        
        self.view.backgroundColor = .black.withAlphaComponent(0.6)
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        showDatePicker()
    }

    
    func showDatePicker() {
        datePicker = UIDatePicker()
        datePicker?.backgroundColor = UIColor.yellow
        datePicker?.tintColor = .appRed
        datePicker?.datePickerMode = .date
        datePicker?.date = Date().addDay(n: 1)
        datePicker?.maximumDate = Date()
        datePicker?.locale = .current
        datePicker?.preferredDatePickerStyle = .wheels
        datePicker?.addTarget(self, action: #selector(handleDateSelection), for: .valueChanged)
        addDatePickerAsSubview()
    }
    
    
    @IBAction func updateDatePicker(_ sender: Any) {
        guard let segmentedControl = sender as? UISegmentedControl else { return }

        switch segmentedControl.selectedSegmentIndex {
            case 0: datePicker?.preferredDatePickerStyle = .compact
            case 1: datePicker?.preferredDatePickerStyle = .inline
            case 2: datePicker?.preferredDatePickerStyle = .wheels
            default: break
        }

        updateDatePickerConstraints()
    }
    
    
    
    func addDatePickerAsSubview() {
        guard let datePicker = datePicker else { return }
        self.vwBg.addSubview(datePicker)
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        updateDatePickerConstraints()
    }
    
    
    func updateDatePickerConstraints() {
        guard let datePicker = datePicker else { return }
        
        // Remove any previously set constraints.
        self.vwBg.removeConstraints(datePickerConstraints)
        datePickerConstraints.removeAll()
        
        // Set new constraints depending on the date picker style.
        datePickerConstraints.append(datePicker.centerYAnchor.constraint(equalTo: self.view.centerYAnchor))
        
        if datePicker.preferredDatePickerStyle != .inline {
            datePickerConstraints.append(datePicker.centerXAnchor.constraint(equalTo: self.view.centerXAnchor))
        } else {
            datePickerConstraints.append(datePicker.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 8))
            datePickerConstraints.append(datePicker.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -8))
        }
        
        // Activate all constraints.
        NSLayoutConstraint.activate(datePickerConstraints)
    }
    
    @objc func btnDonePressed() {
        guard let picker = datePicker else { return }
        print("Selected date/time:", picker.date)
        self.onDateSelected?(picker.date)
        self.dismiss(animated: true)
    }
    
    @objc func btnTappedBG() {
        self.dismiss(animated: true)
    }
    
    @objc func handleDateSelection() {
        
    }
    
}
