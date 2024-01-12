//
//  CategoryCollectionTVC.swift
//  MyEscape
//
//  Created by Sandeep Singh on 12/01/24.
//

import UIKit

class CategoryCollectionTVC: UITableViewCell, CardTableViewCell {
    @IBOutlet weak var lbltitle: UILabel!
    @IBOutlet weak var collView: UICollectionView!
    
    var selectRowTapped: (() -> Void)?
    private var category: [String] = []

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
        if let images = uiModel.categories {
            self.category = images
            collView.reloadData()
        }
        self.selectRowTapped = uiModel.selectRowTapped
        
        self.lbltitle.text = uiModel.title
        
    }
    
    @IBAction func btnSelectRowPressed(_ sender: UIButton) {
        self.selectRowTapped?()
    }
}
extension CategoryCollectionTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        category.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCell(withType: CategoryDetailCVC.self, for: indexPath)
        let obj = category[indexPath.item]
        
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = UIScreen.main.bounds.size.width
        return CGSize(width: 92, height: 118)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectRowTapped?()
    }
    
}
extension CategoryCollectionTVC {
    struct UiModel {
        let title: String?
        let categories: [String]?
        var selectRowTapped: (() -> Void)?
    }
}
