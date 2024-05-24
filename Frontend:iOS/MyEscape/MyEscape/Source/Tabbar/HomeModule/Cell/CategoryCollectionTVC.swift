//
//  CategoryCollectionTVC.swift
//  MyEscape
//
//  Created by Kshitij on 12/01/24.
//

import UIKit
import MyEscapeAPI

class CategoryCollectionTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var collView: UICollectionView!
    
    var selectRowTapped: ((ThemeCustom) -> Void)?
    private var category: [ThemeCustom] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collView.registerCell(type: CategoryDetailCVC.self)
        collView.delegate = self
        collView.dataSource = self
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? CategoryCollectionTVC.UiModel else { return }
        self.category = uiModel.categories
        collView.reloadData()
        self.selectRowTapped = uiModel.selectRowTapped
        
        self.lbltitle.text = uiModel.title
        
        if uiModel.isloading {
            self.addSkeletonView()
        } else {
            self.collView.hideSkeletonView()
        }
    }
    
    private func addSkeletonView() {
        self.collView.showSkeletonView(configurations: [
            .skeleton(frame: .init(x: 20, y: 0, width: 152, height: 197), cornerRadius: 4),
            .skeleton(frame: .init(x: 192, y: 0, width: 152, height: 197), cornerRadius: 4),
            .skeleton(frame: .init(x: 364, y: 0, width: 152, height: 197), cornerRadius: 4)])
    }
    
}
extension CategoryCollectionTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        category.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: CategoryDetailCVC.self, for: indexPath)
        let obj = category[indexPath.item]
        cell.lblName.text = obj.theme ?? ""
        cell.imgCat.image = UIImage(named: obj.theme ?? "")
        cell.vwBgColor.backgroundColor = .getRandomAppRedColor(index: indexPath.item)
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 92, height: 118)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectRowTapped?(category[indexPath.item])
    }
    
}
extension CategoryCollectionTVC {
    struct UiModel {
        let title: String?
        let isloading: Bool
        var categories: [ThemeCustom] = []
        var selectRowTapped: ((ThemeCustom) -> Void)?
    }
}
