//
//  PlaceholderTextView.swift
//  MyEscape
//
//  Created by Kshitij on 04/08/23.
//

import Foundation
import UIKit

class PlaceholderTextView: UITextView {
    private let placeholderLabel = UILabel()

    var placeholder: String = "" {
        didSet {
            placeholderLabel.text = placeholder
            setNeedsLayout()
        }
    }

    override var text: String! {
        didSet {
            placeholderLabel.isHidden = !text.isEmpty
        }
    }

    // MARK: - Initializers

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupPlaceholderLabel()
        roundedCorner(radius: 8)
    }

    override init(frame: CGRect, textContainer: NSTextContainer?) {
        super.init(frame: frame, textContainer: textContainer)
        setupPlaceholderLabel()
        roundedCorner(radius: 8)
    }

    // MARK: - Private Helper Methods

    private func setupPlaceholderLabel() {
        placeholderLabel.font = font
        placeholderLabel.textColor = UIColor.lightGray
        placeholderLabel.numberOfLines = 0
        addSubview(placeholderLabel)

        NotificationCenter.default.addObserver(self, selector: #selector(textDidChange), name: UITextView.textDidChangeNotification, object: nil)
    }

    @objc private func textDidChange() {
        placeholderLabel.isHidden = !text.isEmpty
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let placeholderSize = placeholderLabel.sizeThatFits(bounds.size)
        placeholderLabel.frame = CGRect(x: 5, y: 8, width: placeholderSize.width, height: placeholderSize.height)
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
