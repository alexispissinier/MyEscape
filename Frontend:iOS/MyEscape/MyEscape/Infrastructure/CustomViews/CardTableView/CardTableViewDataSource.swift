import UIKit

public class CardTableViewDataSource: NSObject, UITableViewDataSource {
    private var sections: [CardTableViewSection] = []

    public init(sections: [CardTableViewSection]) {
        self.sections = sections
    }

    public func numberOfSections(in tableView: UITableView) -> Int {
        sections.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        sections[section].items.count
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = sections[indexPath.section]
        let cell = tableView.dequeueReusableCell(
            withIdentifier: section.identifier,
            for: indexPath
        )
        cell.accessoryType = .none
        cell.selectionStyle = .none
        (cell as? CardTableViewCell)?.setup(with: section.items[indexPath.item])
        return cell
    }
}
