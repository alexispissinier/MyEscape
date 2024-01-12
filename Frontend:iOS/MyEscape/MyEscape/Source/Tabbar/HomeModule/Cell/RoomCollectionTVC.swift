//
//  RoomCollectionTVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 12/01/24.
//

import UIKit

class RoomCollectionTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var collView: UICollectionView!
    
    var selectRowTapped: (() -> Void)?
    private var images: [String] = []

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
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomCollectionTVC.UiModel else { return }
        if let images = uiModel.rooms {
            self.images = images
            collView.reloadData()
        }
        self.selectRowTapped = uiModel.selectRowTapped
        
        self.lbltitle.text = uiModel.title
        
    }
    
    @IBAction func btnSelectRowPressed(_ sender: UIButton) {
        self.selectRowTapped?()
    }
}
extension RoomCollectionTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: RoomDetailCVC.self, for: indexPath)
        let obj = images[indexPath.item]
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = UIScreen.main.bounds.size.width
        return CGSize(width: 200, height: 160)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectRowTapped?()
    }
    
}
extension RoomCollectionTVC {
    struct UiModel {
        let title: String?
        let rooms: [String]?
        var selectRowTapped: (() -> Void)?
    }
}
