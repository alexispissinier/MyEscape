import UIKit

public protocol CardCollectionViewCell {
    func setup(with model: Any?)
}

public class CardCollectionView: UICollectionView {
    private var localDataSource: CardCollectionViewDataSource?
    private var registeredCells: [String] = []
    private let spacing: CGFloat

    public init(frame: CGRect, spacing: CGFloat = 12) {
        self.spacing = spacing
        let layout = UICollectionViewFlowLayout()
        layout.sectionInsetReference = .fromContentInset
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize

        layout.minimumLineSpacing = spacing
        layout.minimumInteritemSpacing = spacing
        super.init(frame: frame, collectionViewLayout: layout)
    }
    
    required init?(coder: NSCoder) {
        self.spacing = 12
        let layout = UICollectionViewFlowLayout()
        layout.sectionInsetReference = .fromContentInset
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize

        layout.minimumLineSpacing = spacing
        layout.minimumInteritemSpacing = spacing
        super.init(coder: coder)
    }

    public func reloadCards(for sections: [CardCollectionViewSection]) {
        checkForCellRegistration(with: sections)
        localDataSource = CardCollectionViewDataSource(sections: sections)
        dataSource = localDataSource
        reloadData()
    }

    private func checkForCellRegistration(with sections: [CardCollectionViewSection]) {
        let cellTypes = sections.compactMap { $0.cellType }
        for cellType in cellTypes {
            guard !registeredCells.contains(String(describing: cellType.self)) else { continue }
            register(cell: cellType)
        }
    }

    private func register<T: UICollectionViewCell>(cell: T.Type) {
        register(cell, forCellWithReuseIdentifier: String(describing: cell.self))
        registeredCells.append(String(describing: cell.self))
    }

    override public func reloadData() {
        super.reloadData()
        invalidateIntrinsicContentSize()
    }

    override public var intrinsicContentSize: CGSize {
        collectionViewLayout.collectionViewContentSize
    }
}
