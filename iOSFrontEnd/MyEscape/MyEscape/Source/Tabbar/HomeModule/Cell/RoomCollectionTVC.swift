//
//  RoomCollectionTVC.swift
//  MyEscape
//
//  Created by Kshitij on 12/01/24.
//

import UIKit
import CoreLocation

class RoomCollectionTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var collView: UICollectionView!
    
    var selectRowTapped: ((_ room : RoomCustom) -> Void)?
    private var rooms: [RoomCustom] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collView.registerCell(type: RoomDetailCVC.self)
        collView.delegate = self
        collView.dataSource = self
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    private func addSkeletonView() {
        self.collView.showSkeletonView(configurations: [
            .skeleton(frame: .init(x: 20, y: 0, width: 200, height: 160), cornerRadius: 4),
            .skeleton(frame: .init(x: 240, y: 0, width: 200, height: 160), cornerRadius: 4),
            .skeleton(frame: .init(x: 460, y: 0, width: 200, height: 160), cornerRadius: 4)])
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomCollectionTVC.UiModel else { return }
        if let roomlist = uiModel.rooms {
            self.rooms = roomlist
            collView.reloadData()
        }
        self.selectRowTapped = uiModel.selectRowTapped
        
        self.lbltitle.text = uiModel.title
        if uiModel.isloading {
            self.addSkeletonView()
        } else {
            self.collView.hideSkeletonView()
        }
        
    }
    
    @IBAction func btnSelectRowPressed(_ sender: UIButton) {
        
    }
}
extension RoomCollectionTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        rooms.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: RoomDetailCVC.self, for: indexPath)
        var obj = rooms[indexPath.item]
        
        // Set isPlayed status from FavoriteManager
        obj.isPlayed = FavoriteManager.sharedInstance.isRoomPlayed(roomId: obj.id ?? "")
        
        cell.lbltitle.text = obj.roomName
        cell.lblSubTitle.text = obj.company?.companyName
        if let themeArr = obj.theme{
            cell.lblType.text = themeArr.joined(separator: " | ")
        }
        
        
        let myLocation = CLLocation(latitude: LocationService.sharedInstance.lastLocation?.coordinate.latitude ?? 0.0, longitude: LocationService.sharedInstance.lastLocation?.coordinate.longitude ?? 0.0)

        //room location
        let roomLocation = CLLocation(latitude: obj.locationLatitude?.toDouble() ?? 0.0, longitude: obj.locationLongitude?.toDouble() ?? 0.0)

        //Measuring my distance to room (in km)
        let distance = myLocation.distance(from: roomLocation) / 1000
        
        cell.lblDistance.text = LocationService.sharedInstance.lastLocation?.coordinate.latitude == nil ? "" : String(format: "%.1fkm", distance)
        cell.imgBg.kf.setImage(with: URL(string: obj.roomMainImage?.first ?? "" ))
        
        // Show played indicator if room has been played
        cell.showPlayedIndicator(obj.isPlayed ?? false)
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = UIScreen.main.bounds.size.width
        return CGSize(width: 200, height: 160)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.selectRowTapped?(rooms[indexPath.item])
    }
    
}
extension RoomCollectionTVC {
    struct UiModel {
        let title: String?
        let rooms: [RoomCustom]?
        let isloading: Bool
        var selectRowTapped: ((_ room : RoomCustom) -> Void)?
    }
}
