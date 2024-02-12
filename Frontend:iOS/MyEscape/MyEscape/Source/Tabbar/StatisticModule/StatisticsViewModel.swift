//
//  StatisticsViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/29/24.
//

import Foundation
protocol StatisticsViewModelProtocol {
    var userProfile: UserProfile? { get }
    var profileFetchSuccess: Bindable<Bool> { get }
    func getProfileData()
}

class StatisticsViewModel: StatisticsViewModelProtocol {
    var userProfile: UserProfile? = nil
    var profileFetchSuccess: Bindable<Bool> = .init(false)
    func getProfileData(){
        
    }
}
