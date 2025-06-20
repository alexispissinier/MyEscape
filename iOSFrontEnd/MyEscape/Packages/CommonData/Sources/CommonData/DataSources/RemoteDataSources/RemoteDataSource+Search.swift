//
//  File.swift
//  
//
//  Created by Sandeep Singh on 28/03/24.
//

import Foundation
public extension RemoteDataSource {
    static let urlPostFixForMedia = "?sp=racwdl&st=2025-04-25T15:24:33Z&se=2030-05-31T23:24:33Z&spr=https&sv=2024-11-04&sr=c&sig=su9ZZITVAh2s2qpEXLSt5uJQVr0Tc6lNbyG6ivxITrM%3D"
    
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
    
    static func getRecommendationData(
        with input: RecommendationRequestModel,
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
}
