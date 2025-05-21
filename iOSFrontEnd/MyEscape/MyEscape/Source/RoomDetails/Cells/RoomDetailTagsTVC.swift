//
//  RoomDetailTagsTVC.swift
//  MyEscape
//
//  Created by Kshitij on 25/01/24.
//

import UIKit

class RoomDetailTagsTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var collView: UICollectionView!
    
    private var arrTags: [String] = []
    private var  arrColorCode: [String] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collView.registerCell(type: RoomTagsCVC.self)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? RoomDetailTagsTVC.UiModel else { return }
        if let arrTags = uiModel.arrTags {
            self.arrTags = arrTags
            self.arrColorCode = uiModel.arrColorCode ?? []
            collView.reloadData()
        }
                
    }
    
}
extension RoomDetailTagsTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        arrTags.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: RoomTagsCVC.self, for: indexPath)
        let obj = arrTags[indexPath.item]
      //  cell.imgFlag
        cell.lblTag.text = obj
        cell.vwBg.backgroundColor = UIColor.hexStringToUIColor(hexStr: arrColorCode[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
    }
    
}
extension RoomDetailTagsTVC {
    struct UiModel {
        let arrTags: [String]?
        let arrColorCode: [String]?
    }
}


