//
//  AddTagTableViewCell.swift
//  MyEscape
//
//  Created by Kshitij on 04/08/23.
//

import UIKit

class AddTagTableViewCell: UITableViewCell, CardTableViewCell {
    @IBOutlet private weak var collectionView: UICollectionView!
    
    private var tags: [Tag]!
    
    @IBOutlet weak var consHeight: NSLayoutConstraint!
    private var tagSelected: (([Tag]) -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        collectionView.collectionViewLayout = createLeftAlignedLayout()
        
        collectionView.registerCell(type: TagCollectionViewCell.self)
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    private func createLeftAlignedLayout() -> UICollectionViewLayout {
        let item = NSCollectionLayoutItem(          // this is your cell
            layoutSize: NSCollectionLayoutSize(
                widthDimension: .estimated(40),         // variable width
                heightDimension: .absolute(42)          // fixed height
            )
        )
        
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: .init(
                widthDimension: .fractionalWidth(1.0),  // 100% width as inset by its Section
                heightDimension: .estimated(42)         // variable height; allows for multiple rows of items
            ),
            subitems: [item]
        )
        group.contentInsets = .init(top: 0, leading: 0, bottom: 0, trailing: 8)
        group.interItemSpacing = .fixed(0)         // horizontal spacing between cells
        
        return UICollectionViewCompositionalLayout(section: .init(group: group))
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setup(with model: Any?) {
        guard let uiModel = model as? UiModel else { return }
        
        self.consHeight.constant = self.getCollectioCellHeightForTag(arrString: uiModel.tags.compactMap({ ob in ob.title }))
        
        self.tags = uiModel.tags
        tagSelected = uiModel.tagSelected
        collectionView.reloadData()
    }
    
    func getCollectioCellHeightForTag(arrString: [String]) -> CGFloat {
        let contentWidth = screenWidth - 40
        let cellSpace: CGFloat = 0
        
        var width: CGFloat = 0
        var rowCount = 1
        
        for value in arrString {
            let cellWidth = value.WidthWithNoConstrainedHeight(font: UIFont.SourceSansProMedium(ofSize: 14.0)) + 29
            
            if width + cellWidth <= contentWidth {
                width += (cellWidth + cellSpace)
            } else {
                width = (cellWidth + cellSpace)
                rowCount += 1
            }
        }
        let lineSpace = 1 * CGFloat(rowCount - 1)
        let height = (42 * CGFloat(rowCount) + 0)
        return height
    }
}

extension AddTagTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        tags.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let tag = tags[indexPath.item]
        
        let cell = collectionView.dequeueCell(withType: TagCollectionViewCell.self, for: indexPath)
//        cell.tagLabel.text = tag.title
//        cell.tagLabel.textColor = tag.isSelected ? UIColor.white : UIColor.gray
//        let fontAttributes = [NSAttributedString.Key.font: UIFont.SourceSansProMedium(ofSize: 14.0), NSAttributedString.Key.foregroundColor: tag.isSelected ? UIColor.white : UIColor.gray]
        
        cell.tagLabel.attributedText = NSAttributedString(string: tag.title, attributes: [NSAttributedString.Key.font: UIFont.SourceSansProMedium(ofSize: 14.0), NSAttributedString.Key.foregroundColor: tag.isSelected ? UIColor.white : UIColor.gray])
        
        cell.bgView.backgroundColor = tag.isSelected ? UIColor.appRed : UIColor.white
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedTag = tags[indexPath.item]
        tags[indexPath.item].isSelected = !tags[indexPath.item].isSelected
        collectionView.reloadData()
        
        tagSelected?(tags.filter({ $0.isSelected }))
    }
    
}

extension AddTagTableViewCell {
    struct UiModel {
        let tags: [Tag]
        let tagSelected: (([Tag]) -> Void)?
    }
}

struct Tag {
    var title: String
    var difficulty: DifficultyEnum?
    var Theme: ThemeCustom?
    var isSelected = false
}
