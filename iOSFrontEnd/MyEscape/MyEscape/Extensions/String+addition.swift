//
//  String+addition.swift
//  MyEscape
//
//  Created by Kshitij on 28/07/23.
//

import Foundation
import UIKit
extension String {
    var length: Int {
        return self.count
    }
    
    func substring(fromIndex: Int) -> String {
        return self[min(fromIndex, length) ..< length]
    }
    
    func substring(toIndex: Int) -> String {
        return self[0 ..< max(0, toIndex)]
    }
    
    subscript (r: Range<Int>) -> String {
        let range = Range(uncheckedBounds: (lower: max(0, min(length, r.lowerBound)),
                                            upper: min(length, max(0, r.upperBound))))
        let start = index(startIndex, offsetBy: range.lowerBound)
        let end = index(start, offsetBy: range.upperBound - range.lowerBound)
        return String(self[start ..< end])
    }
    
    static func trim(text:String) ->String{
        return text.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
    }
    
    static func isNilOrEmpty(text:String?) ->Bool{
        return text == nil || trim(text: text!).isEmpty
    }
    
    static func isSame(text1: String, text2: String) -> Bool {
        return text1.caseInsensitiveCompare(text2) == ComparisonResult.orderedSame
    }
    
    func properCased() -> String {
        return prefix(1).uppercased() + dropFirst()
    }
    
    var isNumber: Bool {
        return !isEmpty && rangeOfCharacter(from: CharacterSet.decimalDigits.inverted) == nil
    }
    
    func trim() -> String {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    func isBlankString()-> Bool {
        return self.trim().count == 0
    }
    
    var isNumeric: Bool {
        guard self.count > 0 else { return false }
        let nums: Set<Character> = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]
        return Set(self).isSubset(of: nums)
        
    }
    
    func convertToShowFormatDate(dateFormatForInput inputformat: String, dateFormatForOutput outformat: String) -> String {
        
        let dateFormatterDate = DateFormatter()
        dateFormatterDate.dateFormat = inputformat //Your date format
        if dateFormatterDate.date(from: self) == nil {
            return ""
        }
        let serverDate: Date = dateFormatterDate.date(from: self)! //according to date format your date string
        
        let dateFormatterString = DateFormatter()
        dateFormatterString.dateFormat = outformat //Your New Date format as per requirement change it own
        let newDate: String = dateFormatterString.string(from: serverDate) //pass Date here
        
        return newDate
    }
    func convertDateString(fromFormat: String, toFormat: String) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = fromFormat
        if self == "" {
            return "N/A"
        }
        if let fromDate = formatter.date(from: self){
            formatter.dateFormat = toFormat
            return formatter.string(from: fromDate)
        }else{
            return "N/A"
        }
        
    }
    func convertStringToDate(fromFormat: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = fromFormat
        if self == "" {
            return nil
        }
        return formatter.date(from: self)
    }
    func convertStringToDateUSPOSFIX(fromFormat: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = fromFormat
        if self.lowercased().contains("am") || self.lowercased().contains("pm") {
            formatter.locale = Locale(identifier: "en_US_POSIX")
        }
        if let dt = formatter.date(from: self) {
            return dt
        }
        
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = fromFormat
        if self == "" {
            return nil
        }
        return formatter.date(from: self)
    }
    func isTimeInMorning(fromFormat: String?) -> Bool{
        let formatter = DateFormatter()
        if self.lowercased().contains("am") || self.lowercased().contains("pm") {
            formatter.locale = Locale(identifier: "en_US_POSIX")
        }
        
        formatter.dateFormat = fromFormat
        if self == "" {
            return false
        }
        if let date = formatter.date(from: self) {
            let hour = Calendar.current.component(.hour, from: date)
            switch hour {
            case 0..<12 : return true
            case 12..<18 : return false
            default : return false
            }
        } else {
            formatter.locale = Locale(identifier: "en_US_POSIX")
               formatter.dateFormat = fromFormat
            if let date = formatter.date(from: self) {
                let hour = Calendar.current.component(.hour, from: date)
                switch hour {
                case 0..<12 : return true
                case 12..<18 : return false
                default : return false
                }
            }
            return false
        }
    }
    func isTimeInAfternoon(fromFormat: String?) -> Bool{
        let formatter = DateFormatter()
        if self.lowercased().contains("am") || self.lowercased().contains("pm") {
            formatter.locale = Locale(identifier: "en_US_POSIX")
        }
        formatter.dateFormat = fromFormat
        if self == "" {
            return false
        }
        if let date = formatter.date(from: self) {
            let hour = Calendar.current.component(.hour, from: date)
            switch hour {
            case 0..<12 : return false
            case 12..<18 : return true
            default : return false
            }
        } else {
            formatter.locale = Locale(identifier: "en_US_POSIX")
               formatter.dateFormat = fromFormat
            if let date = formatter.date(from: self) {
                let hour = Calendar.current.component(.hour, from: date)
                switch hour {
                case 0..<12 : return false
                case 12..<18 : return true
                default : return false
                }
            }
            return false
        }
    }
    func isTimeInEvening(fromFormat: String?) -> Bool{
        let formatter = DateFormatter()
        if self.lowercased().contains("am") || self.lowercased().contains("pm") {
            formatter.locale = Locale(identifier: "en_US_POSIX")
        }
        formatter.dateFormat = fromFormat
        if self == "" {
            return false
        }
        if let date = formatter.date(from: self) {
            let hour = Calendar.current.component(.hour, from: date)
            switch hour {
            case 0..<12 : return false
            case 12..<18 : return false
            default : return true
            }
        } else {
            formatter.locale = Locale(identifier: "en_US_POSIX")
               formatter.dateFormat = fromFormat
            if let date = formatter.date(from: self) {
                let hour = Calendar.current.component(.hour, from: date)
                switch hour {
                case 0..<12 : return false
                case 12..<18 : return false
                default : return true
                }
            }
            return false
        }
    }
    func isTimeNotAvailable(fromFormat: String?) -> Bool{
        if self == "" {
            return true
        } else {
            return false
        }
    }
    func convertDateByAddingDays(fromFormat: String, toFormat: String, addDay : Int) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = fromFormat
        if self == "" {
            return "N/A"
        }
        let fromDate = formatter.date(from: self)!
        formatter.dateFormat = toFormat
        return formatter.string(from: Calendar.current.date(byAdding: .day, value: addDay, to: fromDate) ?? Date() )
    }
    
    func isValidEmail() -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: self.trim())
    }
    
    static func className(_ aClass: AnyClass) -> String {
        return NSStringFromClass(aClass).components(separatedBy: ".").last!
    }
    
    func equals(_ find: String) -> Bool {
        return self == find
    }
    
    func contains(_ find: String) -> Bool {
        if let _ = self.range(of: find) {
            return true
        }
        return false
    }
    func urlScheme(scheme:String) -> URL? {
        if let url = URL.init(string: self) {
            var components = URLComponents.init(url: url, resolvingAgainstBaseURL: false)
            components?.scheme = scheme
            return components?.url
        }
        return nil
    }
    static func format(decimal:Float, _ maximumDigits:Int = 1, _ minimumDigits:Int = 1) ->String? {
        let number = NSNumber(value: decimal)
        let numberFormatter = NumberFormatter()
        numberFormatter.maximumFractionDigits = maximumDigits
        numberFormatter.minimumFractionDigits = minimumDigits
        return numberFormatter.string(from: number)
    }
}

extension String {
    func toDouble() -> Double {
        return Double(self) ?? 0.0//NumberFormatter().number(from: self)?.doubleValue ?? 0.0
    }
    
    func removingHTMLTags() -> String {
        guard let data = self.data(using: .utf8) else {
            return self
        }
        
        if let attributedString = try? NSAttributedString(data: data, options: [.documentType: NSAttributedString.DocumentType.html], documentAttributes: nil) {
            return attributedString.string
        } else {
            return self
        }
    }
    func convertTo12HourFormat() -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"
        
        if let date = dateFormatter.date(from: self) {
            dateFormatter.dateFormat = "h a"
            return dateFormatter.string(from: date).lowercased()
        }
        
        return nil
    }
    
}
extension String {
    func strikeThrough() -> NSAttributedString {
        let attributeString =  NSMutableAttributedString(string: self)
        attributeString.addAttribute(
            NSAttributedString.Key.strikethroughStyle,
               value: NSUnderlineStyle.single.rawValue,
                   range:NSMakeRange(0,attributeString.length))
        return attributeString
    }
    func underline() -> NSAttributedString {
        let attributeString =  NSMutableAttributedString(string: self)
        attributeString.addAttribute(
            NSAttributedString.Key.underlineStyle,
               value: NSUnderlineStyle.single.rawValue,
                   range:NSMakeRange(0,attributeString.length))
        return attributeString
    }
}
struct OffsetWithDate{
    var offset: Int
    var date: Date?
    var dateStr: String?
    var isExpanded = false
}
extension String {
    func widthOfString(usingFont font: UIFont) -> CGFloat {
        let fontAttributes = [NSAttributedString.Key.font: font]
        let size = self.size(withAttributes: fontAttributes)
        return size.width
    }

    func heightOfString(usingFont font: UIFont) -> CGFloat {
        let fontAttributes = [NSAttributedString.Key.font: font]
        let size = self.size(withAttributes: fontAttributes)
        return size.height
    }

    func sizeOfString(usingFont font: UIFont) -> CGSize {
        let fontAttributes = [NSAttributedString.Key.font: font]
        return self.size(withAttributes: fontAttributes)
    }
    public var trimmedString: String {return trimmingCharacters(in: .whitespacesAndNewlines)}
    public var toInt: Int? {return Int(self)}
}
extension String {
    func ensureMediaUrlPostfix(_ postfix: String) -> String {
        return self.contains(postfix) ? self : self + postfix
    }
}
