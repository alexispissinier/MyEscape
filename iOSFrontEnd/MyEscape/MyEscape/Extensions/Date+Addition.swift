//
//  Date+Addiy=tion.swift
//  MyEscape
//
//  Created by Kshitij on 02/08/23.
//

import Foundation

extension Date {
    public func convertToString(dateformat format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        let defaultTimeZoneStr = formatter.string(from: self)
        return defaultTimeZoneStr
    }
}

extension Date {
    func numberOfNights(from otherDate: Date?) -> Int? {
        guard let end = otherDate else { return nil }
        let calendar = Calendar.current
        
        let startComponents = calendar.dateComponents([.year, .month, .day], from: self)
        let endComponents = calendar.dateComponents([.year, .month, .day], from: end)
        
        guard let startDate = calendar.date(from: startComponents),
              let endDate = calendar.date(from: endComponents) else {
            return nil
        }
        
        if let difference = calendar.dateComponents([.day], from: startDate, to: endDate).day {
            return difference
        }

        return nil
    }
    func daysBetween(_ otherDate: Date) -> Int {
            let calendar = Calendar.current
            let components = calendar.dateComponents([.day], from: self, to: otherDate)
            return components.day ?? 0
        }
    
    func hoursBetween(_ otherDate: Date) -> Int {
            let calendar = Calendar.current
            let components = calendar.dateComponents([.hour], from: self, to: otherDate)
            return components.hour ?? 0
        }
}

extension Array {
    func unique(selector:(Element,Element)->Bool) -> Array<Element> {
        return reduce(Array<Element>()){
            if let last = $0.last {
                return selector(last,$1) ? $0 : $0 + [$1]
            } else {
                return [$1]
            }
        }
    }
}
