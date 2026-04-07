//
//  UILabel+addition.swift
//  MyEscape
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
extension UILabel {
    func textWidth() -> CGFloat {
        return UILabel.textWidth(label: self)
    }

    class func textWidth(label: UILabel) -> CGFloat {
        return textWidth(label: label, text: label.text!)
    }

    class func textWidth(label: UILabel, text: String) -> CGFloat {
        return textWidth(font: label.font, text: text)
    }

    class func textWidth(font: UIFont, text: String) -> CGFloat {
        return textSize(font: font, text: text).width
    }

    class func textHeight(withWidth width: CGFloat, font: UIFont, text: String) -> CGFloat {
        return textSize(font: font, text: text, width: width).height
    }

    class func textSize(font: UIFont, text: String, extra: CGSize) -> CGSize {
        var size = textSize(font: font, text: text)
        size.width = size.width + extra.width
        size.height = size.height + extra.height
        return size
    }

    class func textSize(font: UIFont, text: String, width: CGFloat = .greatestFiniteMagnitude, height: CGFloat = .greatestFiniteMagnitude) -> CGSize {
        let label = UILabel(frame: CGRect(x: 0, y: 0, width: width, height: height))
        label.numberOfLines = 0
        label.font = font
        label.text = text
        label.sizeToFit()
        return label.frame.size
    }

    class func countLines(font: UIFont, text: String, width: CGFloat, height: CGFloat = .greatestFiniteMagnitude) -> Int {
        // Call self.layoutIfNeeded() if your view uses auto layout
        let myText = text as NSString

        let rect = CGSize(width: width, height: height)
        let labelSize = myText.boundingRect(with: rect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)

        return Int(ceil(CGFloat(labelSize.height) / font.lineHeight))
    }

    func countLines(width: CGFloat = .greatestFiniteMagnitude, height: CGFloat = .greatestFiniteMagnitude) -> Int {
        // Call self.layoutIfNeeded() if your view uses auto layout
        let myText = (self.text ?? "") as NSString

        let rect = CGSize(width: width, height: height)
        let labelSize = myText.boundingRect(with: rect, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: self.font], context: nil)

        return Int(ceil(CGFloat(labelSize.height) / self.font.lineHeight))
    }
    
    func makeSelectable() {
        self.isSelectable = true
        self.isUserInteractionEnabled = true
    }
}
