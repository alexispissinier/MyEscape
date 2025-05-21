import UIKit

public struct CardTableViewSection {
    let cellType: UITableViewCell.Type?
    let items: [Any]
    let identifier: String

    public init<T: UITableViewCell>(_ cellType: T.Type) {
        self.cellType = cellType
        self.items = [""]
        self.identifier = String(describing: cellType.self)
    }

    public init<T: UITableViewCell>(_ cellType: T.Type, items: [Any]) {
        self.cellType = cellType
        self.items = items
        self.identifier = String(describing: cellType.self)
    }

    public init<T: UITableViewCell>(_ cellType: T.Type, item: Any?) {
        self.cellType = cellType
        if let item = item {
            self.items = [item]
        } else {
            self.items = [""]
        }
        self.identifier = String(describing: cellType.self)
    }

    public init<T: UITableViewCell>(_ cellType: T.Type, count: Int) {
        self.cellType = cellType
        self.items = (0..<count).compactMap { $0.description }
        self.identifier = String(describing: cellType.self)
    }
}
