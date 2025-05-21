import UIKit

public class CardCollectionViewDataSource: NSObject, UICollectionViewDataSource {
    private var sections: [CardCollectionViewSection] = []

    public init(sections: [CardCollectionViewSection]) {
        self.sections = sections
    }

    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        sections.count
    }
    
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        sections[section].items.count
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let section = sections[indexPath.section]
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: section.identifier, for: indexPath)
        (cell as? CardCollectionViewCell)?.setup(with: section.items[indexPath.item])
        return cell
    }
}
