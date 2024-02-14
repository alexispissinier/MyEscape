//
//  AddRoomVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 01/02/24.
//

import Foundation

protocol AddRoomVCViewModelProtocol {
    var isLoading: Bindable<Bool> { get }
}

class AddRoomVCViewModel: AddRoomVCViewModelProtocol {
   
    let isLoading: Bindable<Bool> = Bindable(false)
    let roomUpdated: Bindable<Bool> = Bindable(false)
    
    
    init() {
        
    }
}
