//
//  AddRoomVC.swift
//  MyEscape
//
//  Created by Kshitij on 29/01/24.
//

import UIKit

class AddRoomVC: UIViewController {
    @IBOutlet private weak var tableView: CardTableView!
    private var viewModel: AddRoomVCViewModelProtocol!
    
    var roomName: String = ""
    
    var winStatus: WinLooseEnum = .win
    
    var timeMins: String?
    
    var date: Date?
    
    private var imagePicker: ImagePicker?
    
    var ratingValue: Double = 5.0
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.loadCards()
        self.setup()
    }
    private func setup() {
        
        imagePicker = .init(onController: self, completion: { [weak self] image in
            //self?.uploadSelectedPhoto(image: image)
             self?.loadCards()
        })
    }

    @IBAction func btnBackPressed(_ sender: UIButton) {
        self.dismiss(animated: true) {
            
        }
    }
    
    func setDependancy(
        viewModel: AddRoomVCViewModelProtocol
    ) {
        self.viewModel = viewModel
    }
}
extension AddRoomVC{
    private func loadCards() {
        var sections = [CardTableViewSection]()
        
        sections.append(CardTableViewSection(
            AddRoomNameTVC.self,
            item: AddRoomNameTVC.UiModel(pickRoomTapped: {
                
            })
        ))
        sections.append(CardTableViewSection(
            RoomWinLoseTVC.self,
            item: RoomWinLoseTVC.UiModel(currentState: .win, onWinLooseSelected: { winStatus in
                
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
            item: RoomAddDateTVC.UiModel(dateStr: "", pickDateTapped: {
                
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
            item: RoomUploadImageTVC.UiModel(image: nil, selectedImage: self.imagePicker?.lastSelectedImage, onCameraTap: {
                self.imagePicker?.openImagePicker()
            })
        ))
        sections.append(CardTableViewSection(
            RoomAddCancelTVC.self,
            item: RoomAddCancelTVC.UiModel(isValid: true, submitTapped: {
                
            }, cancelTapped: {
                
            })
        ))
        
        tableView.reloadCards(for: sections)
    }
}

