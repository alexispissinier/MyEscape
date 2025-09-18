//
//  AddRoomVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit
import Loaf
import ProgressHUD
import CommonData
import MyEscapeAPI

class AddRoomVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: AddRoomVCViewModelProtocol!
    public var roomPLayed : UsersQuery.Data.Users.Item.RoomUser.Item?
    private var roomName: String = ""
    public var roomObj: Value?
    private var roomImageName: String = "" //NSUUID().uuidString
    private var isPhotoUpdated = false
    
    private var winStatus: WinLooseEnum = .win
    
    private var timeMins: String?
    
    private var datePicked: Date?
    
    private var imagePicker: ImagePicker?
    private var arrNameStr = [String]()
    
    private var ratingValue: Double = 5.0
    private var datePicker: UIDatePicker?
    @IBOutlet weak var lblAddPart: UILabel?
    private var datePickerConstraints = [NSLayoutConstraint]()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if self.roomPLayed != nil {
            self.populateFields()
        } else {
            if self.roomObj != nil {
                self.roomName = self.roomObj?.roomName ?? ""
            }
        }
        self.bind()
        self.loadCards()
        self.setup()
    }
    
    func populateFields() {
        winStatus = WinLooseEnum(rawValue: self.roomPLayed?.gameResult?.lowercased() ?? "win") ?? .win
        
        timeMins = String(self.roomPLayed?.gameDuration ?? 0)
        datePicked = self.roomPLayed?.gameDate?.convertStringToDate(fromFormat: "yyyy-MM-dd'T'HH:mm:ss.SSSZ")
        if !(self.roomPLayed?.friends?.isEmpty ?? false) {
            arrNameStr = self.roomPLayed?.friends?.components(separatedBy: ";") ?? []
        }
        ratingValue = Double(self.roomPLayed?.gameRating ?? 0)
        
        roomImageName = self.roomPLayed?.gameImage ?? ""
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
//        showDatePicker()
    }
    func showDatePicker() {
        datePicker = UIDatePicker()
        datePicker?.datePickerMode = .date
        datePicker?.date = Date()
        datePicker?.locale = .current
        datePicker?.preferredDatePickerStyle = .inline
        datePicker?.addTarget(self, action: #selector(handleDateSelection), for: .valueChanged)
        addDatePickerAsSubview()
    }
    func addDatePickerAsSubview() {
        guard let datePicker = datePicker else { return }
        self.view.addSubview(datePicker)
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        updateDatePickerConstraints()
    }
    
    
    func updateDatePickerConstraints() {
        guard let datePicker = datePicker else { return }
        
        // Remove any previously set constraints.
        self.view.removeConstraints(datePickerConstraints)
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
    
    
    @objc func handleDateSelection() {
        guard let picker = datePicker else { return }
        print("Selected date/time:", picker.date)
    }
    
    private func setup() {
        if self.roomPLayed != nil {
            self.lblAddPart?.text = "Edit a part"~
        } else {
            self.lblAddPart?.text = "Add a part"~
        }
        
        imagePicker = .init(onController: self, completion: { [weak self] image in
            //self?.uploadSelectedPhoto(image: image)
            self?.isPhotoUpdated = true
             self?.loadCards()
        })
    }
    private func removeDaylightSavingsAdjustmentFrom(date: Date) -> Date {
        return DateFormatter().timeZone.isDaylightSavingTime(for: date)
        ? date.addingTimeInterval(60.0 * 60.0)
        : date
    }
 
    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.dismiss(animated: true) {
            
        }
    }
    
    func btnSavePressed() {
        if isValidInputFields() {
            if self.isPhotoUpdated, let imgTemp = self.imagePicker?.lastSelectedImage {
                let imgUrl = NSUUID().uuidString
                self.roomImageName = AppConfig.mediaStorageBaseURL + "\(imgUrl).png" + AppConfig.mediaURLPostfix
                self.viewModel.uploadRoomPhoto(with: imgUrl, img: imgTemp)
            } else {
                self.saveRoomDetails()
            }
        }
    }
    
    func saveRoomDetails() {
        if self.roomPLayed != nil, let id = roomPLayed?.id {
            self.viewModel.updateRoomToPlayed(idRoomUser: id, gameDate: self.datePicked?.convertToString(dateformat: "yyyy-MM-dd") ?? "", gameDuration: Int(self.timeMins ?? "") ?? 0, gameResult: self.winStatus.apiParam, isPlayed: 1, gameRating: Int(ratingValue), gameImage: self.roomImageName, arrFriends: arrNameStr)
        } else {
            self.viewModel.addRoomToPlayed(roomId: self.roomObj?.id ?? "", gameDate: self.datePicked?.convertToString(dateformat: "yyyy-MM-dd") ?? "", gameDuration: Int(self.timeMins ?? "") ?? 0, gameResult: self.winStatus.apiParam, isPlayed: 1, gameRating: Int(ratingValue), gameImage: self.roomImageName, arrFriends: arrNameStr)
        }
        
    }
    
    func  btnEditPressed() {
        if isValidInputFieldsForEdit() {
            if self.isPhotoUpdated, let imgTemp = self.imagePicker?.lastSelectedImage {
                let imgUrl = NSUUID().uuidString
                self.roomImageName = AppConfig.mediaStorageBaseURL + "\(imgUrl).png" + AppConfig.mediaURLPostfix
                self.viewModel.uploadRoomPhoto(with: imgUrl, img: imgTemp)
                
            } else {
                self.saveRoomDetails()
            }
            
        } else {
            
        }
       
        
    }
    
    func isValidInputFields() -> Bool {
        var isValid = true
        
        if self.roomObj == nil || self.datePicked == nil {
            isValid = false
        }
        
        if (((self.timeMins?.trim().isEmpty) ?? false) || ((self.timeMins?.trim().isEmpty) ?? false)) {
            isValid = false
        }
        
        return isValid
    }
    func isValidInputFieldsForEdit() -> Bool {
        var isValid = true
        
        if self.datePicked == nil {
            isValid = false
        }
        
        if (((self.timeMins?.trim().isEmpty) ?? false) || ((self.timeMins?.trim().isEmpty) ?? false)) {
            isValid = false
        }
        
        
        if self.datePicked == self.roomPLayed?.gameDate?.convertStringToDate(fromFormat: "yyyy-MM-dd'T'HH:mm:ss.SSSZ") &&
            timeMins == String(self.roomPLayed?.gameDuration ?? 0) &&
            winStatus == WinLooseEnum(rawValue: self.roomPLayed?.gameResult?.lowercased() ?? "win") ?? .win &&
            arrNameStr == self.roomPLayed?.friends?.components(separatedBy: ";") ?? [] &&
            ratingValue == Double(self.roomPLayed?.gameRating ?? 0) && !self.isPhotoUpdated{
            isValid = false
        }
        
//            winStatus = WinLooseEnum(rawValue: self.roomPLayed?.gameResult?.lowercased() ?? "win") ?? .win
//            
//            timeMins = String(self.roomPLayed?.gameDuration ?? 0)
//            datePicked = self.roomPLayed?.gameDate?.convertStringToDate(fromFormat: "yyyy-MM-dd'T'HH:mm:ss.SSSZ")
//            arrNameStr = self.roomPLayed?.friends?.components(separatedBy: ";") ?? []
//            ratingValue = Double(self.roomPLayed?.gameRating ?? 0)
        return isValid
    }
    
    func btnCancelPressed() {
        self.dismiss(animated: true) {
            
        }
    }
    
    func btnDeletePressed() {
        
        Router.showPopup(fromVc: self, imgName: "Info-triangle", heading: "DELETE"~, message: "Are you sure you want to delete this part?"~, accept: "OK"~) {
            if let id = self.roomPLayed?.id {
                self.viewModel.deleteRoomPlayed(idRoomUser: id)
            }
        }
    }
    
    
    func setDependancy(
        viewModel: AddRoomVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
    
    func bind() {
        viewModel?.isLoading.bind {[weak self]  loading in
            if loading{
//                self?.btnContinue.showLoader(userInteraction: false)
                ProgressHUD.animate()
            }else{
                // self?.loadCards()
                ProgressHUD.dismiss()
            }
        }
        
        viewModel.isImageUploaded.bind {[weak self] isImageDoneUploading in
            if isImageDoneUploading {
                self?.saveRoomDetails()
            }
        }
        
        viewModel?.roomUpdated.bind {[weak self]  update in
            if update{
                self?.dismiss(animated: true) {
                    
                }
            }else{
                // self?.loadCards()
                ProgressHUD.dismiss()
            }
        }
    }
}
extension AddRoomVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        if self.roomPLayed != nil {
            sections.append(CardTableViewSection(
                RoomWinLoseTVC.self,
                item: RoomWinLoseTVC.UiModel(currentState: winStatus, onWinLooseSelected: { winStatus in
                    self.winStatus = winStatus
                    self.loadCards()
                })
            ))
            
            sections.append(CardTableViewSection(
                RoomAddTimeTVC.self,
                item: RoomAddTimeTVC.UiModel(timeInMins: self.timeMins, timeInMinsUpdated: { str in
                    self.timeMins = str
                }, timeInMinsUpdatedFinished: { str in
                    self.loadCards()
                })
            ))
            
            sections.append(CardTableViewSection(
                RoomAddDateTVC.self,
                item: RoomAddDateTVC.UiModel(dateStr: self.datePicked?.convertToString(dateformat: "dd MMM, yyyy"), pickDateTapped: {
                    var dp = DatePickerViewController()
                    dp.datePicker?.date = self.datePicked ?? Date()
                    dp.onDateSelected = { dateSelected in
                        self.datePicked = dateSelected
                        self.loadCards()
                    }
                    dp.modalPresentationStyle = .overCurrentContext
                    dp.modalTransitionStyle = .crossDissolve
                    self.present(dp, animated: true)
                })
            ))
            
            sections.append(CardTableViewSection(
                RoomAddRateTVC.self,
                item: RoomAddRateTVC.UiModel(starValue: self.ratingValue, onStarValueChanged: { rating in
                    self.ratingValue = rating
                })
            ))
            
            sections.append(CardTableViewSection(
                RoomUploadImageTVC.self,
                item: RoomUploadImageTVC.UiModel(image: roomImageName == "" ? nil : self.roomImageName.ensureMediaUrlPostfix(AppConfig.mediaURLPostfix), selectedImage: self.imagePicker?.lastSelectedImage, onCameraTap: {
                    self.imagePicker?.openImagePicker()
                }, imageTapped: {
                    Router.openImagePreview(imageURL: self.roomImageName.ensureMediaUrlPostfix(AppConfig.mediaURLPostfix), image: self.imagePicker?.lastSelectedImage, navController: self.navigationController)

                })
            ))
            
            sections.append(CardTableViewSection( RoomListTVC.self, item: RoomListTVC.UiModel(
                title: self.roomPLayed?.room.roomName, theme: self.roomPLayed?.room.theme?.items.compactMap({ theme in theme.theme }).joined(separator: " | "), difficulty: DifficultyEnum(rawValue: self.roomPLayed?.room.difficulty ?? "1")?.displayTitle, distance: "", imgUrl: self.roomPLayed?.room.roomMedia?.items.first?.uRLmedia ?? "", review: "\(self.roomPLayed?.room.nbOfRating ?? 0) "+"Reviews"~, companyName: self.roomPLayed?.room.company?.companyName, reviewValue: Float(self.roomPLayed?.room.avgRating ?? 0), selectRowTapped: {
                    if let room = self.roomPLayed?.room {
                        Router.showRoomDetail(room: RoomCustom(obj: room), navController: self.navigationController)
                    }
                    
                })
        ))
            sections.append(CardTableViewSection(
                AddGuestTVC.self,
                item: AddGuestTVC.UiModel(addNamePressed: { str in
                    self.arrNameStr.append(str ?? "")
                    self.loadCards()
                })
            ))
            
            for (index, name) in self.arrNameStr.enumerated() {
                sections.append(CardTableViewSection(
                    GuestDetailTVC.self,
                    item: GuestDetailTVC.UiModel(strName: name, addCrossPressed: {
                        self.arrNameStr.remove(at: index)
                        self.loadCards()
                    })
                ))
            }
            
            sections.append(CardTableViewSection(
                RoomModifyDeleteTVC.self,
                item: RoomModifyDeleteTVC.UiModel(isValid: self.isValidInputFieldsForEdit(), editTapped: {
                    self.btnEditPressed()
                }, deleteTapped: {
                    self.btnDeletePressed()
                })
            ))
        } else {
            sections.append(CardTableViewSection(
                RoomWinLoseTVC.self,
                item: RoomWinLoseTVC.UiModel(currentState: winStatus, onWinLooseSelected: { winStatus in
                    self.winStatus = winStatus
                    self.loadCards()
                })
            ))
            
            sections.append(CardTableViewSection(
                AddRoomNameTVC.self,
                item: AddRoomNameTVC.UiModel(name: self.roomName, pickRoomTapped: {
                    Router.showSearchRoom(fromVc: self) { room in
                        self.roomObj = room
                        self.roomName = room?.roomName ?? ""
                        self.loadCards()
                    }
                })
            ))
            
            sections.append(CardTableViewSection(
                RoomAddTimeTVC.self,
                item: RoomAddTimeTVC.UiModel(timeInMins: self.timeMins, timeInMinsUpdated: { str in
                    self.timeMins = str
                })
            ))
            sections.append(CardTableViewSection(
                RoomAddDateTVC.self,
                item: RoomAddDateTVC.UiModel(dateStr: self.datePicked?.convertToString(dateformat: "dd MMM, yyyy"), pickDateTapped: {
                    var dp = DatePickerViewController()
                    dp.onDateSelected = { dateSelected in
                        self.datePicked = dateSelected
                        self.loadCards()
                    }
                    dp.modalPresentationStyle = .overCurrentContext
                    dp.modalTransitionStyle = .crossDissolve
                    self.present(dp, animated: true)
                })
            ))
            sections.append(CardTableViewSection(
                RoomAddRateTVC.self,
                item: RoomAddRateTVC.UiModel(starValue: self.ratingValue, onStarValueChanged: { rating in
                    self.ratingValue = rating
                })
            ))
            sections.append(CardTableViewSection(
                RoomUploadImageTVC.self,
                item: RoomUploadImageTVC.UiModel(image: roomImageName == "" ? nil : self.roomImageName.ensureMediaUrlPostfix(AppConfig.mediaURLPostfix), selectedImage: self.imagePicker?.lastSelectedImage, onCameraTap: {
                    self.imagePicker?.openImagePicker()
                }, imageTapped: {
                    Router.openImagePreview(imageURL: self.roomImageName.ensureMediaUrlPostfix(AppConfig.mediaURLPostfix), image: self.imagePicker?.lastSelectedImage, navController: self.navigationController)
                })
            ))
            
            sections.append(CardTableViewSection(
                AddGuestTVC.self,
                item: AddGuestTVC.UiModel(addNamePressed: { str in
                    self.arrNameStr.append(str ?? "")
                    self.loadCards()
                })
            ))
            
            for (index, name) in self.arrNameStr.enumerated() {
                sections.append(CardTableViewSection(
                    GuestDetailTVC.self,
                    item: GuestDetailTVC.UiModel(strName: name, addCrossPressed: {
                        self.arrNameStr.remove(at: index)
                        self.loadCards()
                    })
                ))
            }
            
            sections.append(CardTableViewSection(
                RoomAddCancelTVC.self,
                item: RoomAddCancelTVC.UiModel(isValid: self.isValidInputFields(), submitTapped: {
                    self.btnSavePressed()
                }, cancelTapped: {
                    self.btnCancelPressed()
                })
            ))
        }
        
        
        tableView.reloadCards(for: sections)
    }
}

extension Date {
    // Creates a date exactly the same as the input string, with no adjustments for the user's local timezone
    // If no time stamp is provided, and a time component is required, the date returned is in UTC 00:00
    static func createPassiveFormatter(locale: String = "en_US_POSIX", format: String? = nil) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: locale)
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        if let format = format {
            formatter.dateFormat = format
        }
        return formatter
    }
}
enum DateFormat {
    static let utc = "yyyy-MM-dd'T'HH:mm:ss'Z'"
}
