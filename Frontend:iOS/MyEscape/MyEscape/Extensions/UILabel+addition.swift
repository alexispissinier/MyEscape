//
//  UILabel+addition.swift
//  Plannet
//
//  Created by Kshitij on 09/08/23.
//

import UIKit

extension UILabel {
    func setAttributed(for text: String, color: UIColor, font: UIFont?) {
        attributedText = NSAttributedString(
            string: text,
            attributes: NSAttributedString.makeAttribute(
                with: font, color: color
            )
        )
    }

    func findAndApplyAttribute(for value: String, color: UIColor, font: UIFont?) {
        let mutableAttribute = NSMutableAttributedString(attributedString: attributedText ?? NSAttributedString())
        let range = NSString(string: attributedText?.string ?? "").range(of: value)
        mutableAttribute.addAttributes(
            NSAttributedString.makeAttribute(with: font, color: color),
            range: range
        )
        attributedText = mutableAttribute
    }
}

extension NSAttributedString {
    static func makeAttribute(with font: UIFont?, color: UIColor) -> [NSAttributedString.Key : Any] {
        [
            NSAttributedString.Key.font: font ?? .systemFont(ofSize: 24),
            NSAttributedString.Key.foregroundColor: color
        ]
    }
}

extension UILabel {
    func strikethrough() {
        guard let labelText = self.text else { return }
        
        let attributedString = NSMutableAttributedString(string: labelText)
        attributedString.addAttribute(NSAttributedString.Key.strikethroughStyle,
                                      value: NSUnderlineStyle.single.rawValue,
                                      range: NSMakeRange(0, attributedString.length))
        
        self.attributedText = attributedString
    }
    func addUnderline() {
        if let labelText = self.text {
            let attributedString = NSMutableAttributedString(string: labelText)
            attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: attributedString.length))
            self.attributedText = attributedString
        }
    }
    func removeUnderline() {
        if let attributedText = self.attributedText {
            let mutableAttributedString = NSMutableAttributedString(attributedString: attributedText)
            mutableAttributedString.removeAttribute(NSAttributedString.Key.underlineStyle, range: NSRange(location: 0, length: mutableAttributedString.length))
            self.attributedText = mutableAttributedString
        }
    }
}
extension UILabel {
    var maxNumberOfLines: Int {
        let maxSize = CGSize(width: frame.size.width, height: CGFloat(MAXFLOAT))
        let text = (self.text ?? "") as NSString
        let textHeight = text.boundingRect(with: maxSize, options: .usesLineFragmentOrigin, attributes: [.font: font ?? .systemFont(ofSize: 16)], context: nil).height
        let lineHeight = font.lineHeight
        return Int(ceil(textHeight / lineHeight))
    }
}
