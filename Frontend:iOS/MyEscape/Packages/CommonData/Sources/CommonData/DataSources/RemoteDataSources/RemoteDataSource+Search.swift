//
//  File.swift
//  
//
//  Created by Sandeep Singh on 28/03/24.
//

import Foundation
public extension RemoteDataSource {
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
