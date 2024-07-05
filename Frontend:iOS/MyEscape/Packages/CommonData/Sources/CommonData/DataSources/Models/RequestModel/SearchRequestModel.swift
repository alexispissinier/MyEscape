//
//  File.swift
//  
//
//  Created by Kshitij on 27/03/24.
//

import Foundation

public struct SearchRequestModel: Codable {
    public var skip: Int?
    public var top: Int?
    public var count: Bool
    public var orderby: String
    public var select: String
    public var filter: String?
    
    public init(skip: Int?, top: Int?, count: Bool, orderby: String, select: String, filter: String?) {
        self.skip = skip
        self.top = top
        self.count = count
        self.orderby = orderby
        self.select = select
        self.filter = filter
    }
}
