//
//  FavoriteListVC.swift
//  MyEscape
//
//  Created by Kshitij on 11/01/24.
//

import UIKit
import MyEscapeAPI
import CoreLocation

class FavoriteListVC: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    private var viewModel: FavoriteListVCViewModelProtocol!
    @IBOutlet weak var lblHeading: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        self.setDependency()
        
        self.bind()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.viewModel.getFavoriteList()
    }
    
    func setDependency() {
        self.viewModel = FavoriteListVCViewModel.init()
        tableView.registerCell(type: RoomListTVC.self)
    }
    
    func bind() {
//        viewModel.isLoading.bind {[weak self]  loading in
//            if loading{
////                self?.btnContinue.showLoader(userInteraction: false)
//            }else{
//                
//            }
//        }
        
        viewModel.roomsFavorite.bind { [weak self] arr in
            self?.tableView.reloadData {
                
            }
        }
    }

}
extension FavoriteListVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if self.viewModel.getNumberOfRows() == 0 {
            self.lblHeading.text = "My favourites"~
            
            self.tableView.setEmptyMessage("No Favorite available"~)
        } else {
            self.lblHeading.text = "My favourites"~
            
            self.tableView.restore()
        }
        
        return self.viewModel.getNumberOfRows()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueCell(with: RoomListTVC.self, for: indexPath)
        if let room = self.viewModel.getModelForRow(index: indexPath.row)?.room {
            
            let myLocation = CLLocation(latitude: LocationService.sharedInstance.lastLocation?.coordinate.latitude ?? 0.0, longitude: LocationService.sharedInstance.lastLocation?.coordinate.longitude ?? 0.0)

            //room location
            let roomLocation = CLLocation(latitude: room.location?.latitude?.toDouble() ?? 0.0, longitude: room.location?.longitude?.toDouble() ?? 0.0)

            //Measuring my distance to room (in km)
            let distance = myLocation.distance(from: roomLocation) / 1000
            
            cell.setup(with: RoomListTVC.UiModel(
                title: room.roomName, theme: room.theme?.items.first?.theme ?? "", difficulty: DifficultyEnum(rawValue: room.difficulty ?? "1")?.displayTitle, distance: LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance), imgUrl: room.roomMedia?.items.first?.uRLmedia ?? "", review: "\(room.nbOfRating ?? 0) "+"Reviews"~, companyName: room.company?.companyName, reviewValue: Float(room.avgRating ?? 0), selectRowTapped: {
                    Router.showRoomDetail(room: RoomCustom(obj: room), navController: self.navigationController)
                }
        )
            )
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }

//    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
//        if (editingStyle == .delete) {
//            // handle delete (by removing the data from your array and updating the tableview)
//        }
//    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
            -> UISwipeActionsConfiguration? {
            let deleteAction = UIContextualAction(style: .destructive, title: nil) { (_, _, completionHandler) in
                // delete the item here
                
                if let room = self.viewModel.getModelForRow(index: indexPath.row)?.room {
                    FavoriteManager.sharedInstance.addRemoveRoomToFavorite(roomId: room.id, fromVc: self)
                    self.viewModel.removeItemAtRow(index: indexPath.row)
                    self.tableView.reloadData {
                        
                    }
                }
                
                completionHandler(true)
            }
            deleteAction.image = UIImage(named: "Trash")
            deleteAction.backgroundColor = .appRed
            let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
            return configuration
    }
}
