import UIKit

public struct CardCollectionViewSection {
    let cellType: UICollectionViewCell.Type?
    let items: [Any]
    let identifier: String

    public init<T: UICollectionViewCell>(_ cellType: T.Type, items: [Any]) {
        self.cellType = cellType
        self.items = items
        self.identifier = String(describing: cellType.self)
    }
}
