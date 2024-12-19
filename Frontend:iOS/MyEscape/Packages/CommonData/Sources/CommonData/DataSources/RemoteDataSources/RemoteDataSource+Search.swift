//
//  File.swift
//  
//
//  Created by Sandeep Singh on 28/03/24.
//

import Foundation
public extension RemoteDataSource {
    static let urlPostFixForMedia = "?sp=rac&st=2024-11-14T21:02:39Z&se=2027-06-27T04:02:39Z&spr=https&sv=2022-11-02&sr=c&sig=Ot74WcK6AluJbfn6lfe3TIOKXrpLZFIycQ0bbUR77Ns%3D"
    
    static func getSearchData(
        with input: SearchRequestModel,
        success: ((SearchResponseModel) -> Void)?,
        failed: ((Error) -> Void)?
    ) {
        CommonData.perform(
            service: .initMap,
            input: input,
            success: success,
            failed: failed
        )
    }
    
    static func getSuggestionByName(
        with input: SuggestRequestModel,
        success: ((SearchResponseModel) -> Void)?,
        failed: ((Error) -> Void)?
    ) {
        CommonData.perform(
            service: .getSuggestion,
            input: input,
            success: success,
            failed: failed
        )
    }
}
