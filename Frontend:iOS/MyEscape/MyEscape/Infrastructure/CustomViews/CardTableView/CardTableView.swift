import UIKit
import TPKeyboardAvoiding

public protocol CardTableViewCell {
    func setup(with model: Any?)
}

public class CardTableView: TPKeyboardAvoidingTableView {
    private var localDataSource: CardTableViewDataSource?
    private var registeredCells: [String] = []

    public func reloadCards(for sections: [CardTableViewSection]) {
        checkForCellRegistration(with: sections)
        localDataSource = CardTableViewDataSource(sections: sections)
        dataSource = localDataSource
        reloadData()
    }

    private func checkForCellRegistration(with sections: [CardTableViewSection]) {
        let cellTypes = sections.compactMap { $0.cellType }
        for cellType in cellTypes {
            guard !registeredCells.contains(String(describing: cellType.self)) else { continue }
            register(cell: cellType)
        }
    }

    private func register<T: UITableViewCell>(cell: T.Type) {
        let cellId = String(describing: cell)
        register(
            UINib(nibName: cellId, bundle: nil),
            forCellReuseIdentifier: String(describing: cell.self)
        )
    }
}

extension CardTableView {
    func setIndicatorColor(_ color: UIColor) {
        for subview in subviews {
            guard subview.description.contains("ScrollViewScrollIndicator") else { continue }
            guard subview.subviews.first?.backgroundColor != color else { return }
            subview.subviews.first?.backgroundColor = color
        }
    }
}
