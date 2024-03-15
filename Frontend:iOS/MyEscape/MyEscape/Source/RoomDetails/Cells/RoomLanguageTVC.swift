//
//  RoomLanguageTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomLanguageTVC: UITableViewCell, CardTableViewCell{
    @IBOutlet weak var collView: UICollectionView!
    @IBOutlet weak var lblLanguages: UILabel!
    
    private var images: [String] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collView.registerCell(type: FlagCVC.self)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomLanguageTVC.UiModel else { return }
        self.lblLanguages.text = "Available languages"~
        if let images = uiModel.arrFlagImages {
            self.images = images
            collView.reloadData()
        }
                
    }
    
}
extension RoomLanguageTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        images.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: FlagCVC.self, for: indexPath)
        let obj = images[indexPath.item]
        cell.imgFlag.kf.setImage(with: URL(string: obj ))
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 26, height: 16)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
}
extension RoomLanguageTVC {
    struct UiModel {
        let arrFlagImages: [String]?
    }
}
