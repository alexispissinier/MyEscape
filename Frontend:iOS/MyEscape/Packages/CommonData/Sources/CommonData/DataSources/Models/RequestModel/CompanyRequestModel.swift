//
//  File.swift
//  
//
//  Created by Kshitij on 20/02/24.
//

import Foundation

public struct CompanyDetailRequestModel: Codable {
    let ID: String
    
    public init(id: String) {
        ID = id
    }
}
