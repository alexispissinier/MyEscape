//
//  AddRoomVCViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 01/02/24.
//

import Foundation
import MyEscapeAPI
import Loaf
import CommonData

protocol AddRoomVCViewModelProtocol {
    var isLoading: Bindable<Bool> { get }
    var isImageUploaded: Bindable<Bool> { get }
    var roomUpdated: Bindable<Bool> { get }
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String])
    func uploadRoomPhoto(with name: String, img: UIImage)
    func updateRoomToPlayed(idRoomUser: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String])
    func deleteRoomPlayed(idRoomUser: String)
}

class AddRoomVCViewModel: AddRoomVCViewModelProtocol {
   
    let isLoading: Bindable<Bool> = Bindable(false)
    let isImageUploaded: Bindable<Bool> = Bindable(false)
    let roomUpdated: Bindable<Bool> = Bindable(false)
    
    
    init() {
        
    }
    
    func uploadRoomPhoto(with name: String, img: UIImage) {
        var urlRequest = URLRequest(url: URL(string: "https://myescapedevstorage.blob.core.windows.net/media-private/\(name).png\(RemoteDataSource.urlPostFixForMedia)") ?? URL(fileURLWithPath: "") )
        urlRequest.httpMethod = "PUT" // POST
        urlRequest.setValue("image/png", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("BlockBlob", forHTTPHeaderField: "x-ms-blob-type")
        let data = img.jpegData(compressionQuality: CGFloat(0.1))!
        self.isLoading.update(with: true)
        URLSession.shared.uploadTask(with: urlRequest, from: data, completionHandler: { responseData, response, error in
               DispatchQueue.main.async {
                   print(response)
                        guard let responseCode = (response as? HTTPURLResponse)?.statusCode, responseCode == 201  else {
                            self.isLoading.update(with: false)
                             if let error = error {
                                    print(error)
                              }
                              return
                          }
                                  // do your work
                   self.isLoading.update(with: true)
                   self.isImageUploaded.update(with: true)
                      }
        }).resume()
    }
    
    func addRoomToPlayed(roomId: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String]) {
        let user = FavoriteManager.sharedInstance.user
        let query = ExecuteinsertRoomPlayedMutation(userId: user.userId ?? "", roomId: roomId ?? "", gameDateStr: gameDate ?? "", gameDurationInt: gameDuration ?? 0, gameResultStr: gameResult ?? "", isPlayedInt: 1, gameRatingInt: gameRating ?? 5, gameImageStr: gameImage ?? "", friendsStr: arrFriends.joined(separator: ";") ?? "")
        
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                debugPrint(value)
                self?.roomUpdated.update(with: true)
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func updateRoomToPlayed(idRoomUser: String, gameDate: String, gameDuration: Int, gameResult: String, isPlayed: Int, gameRating: Int, gameImage: String, arrFriends: [String]) {
        var user = FavoriteManager.sharedInstance.user
        let query = ExecuteupdateRoomPlayedMutation(idRoomUser: idRoomUser, gameDateStr: gameDate ?? "", gameDurationInt: gameDuration ?? 0, gameResultStr: gameResult ?? "", isPlayedInt: 1, gameRatingInt: gameRating ?? 5, gameImageStr: gameImage ?? "", friendsStr: arrFriends.joined(separator: ";") ?? "")
        
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                debugPrint(value)
                self?.roomUpdated.update(with: true)
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    func deleteRoomPlayed(idRoomUser: String) {
        var user = FavoriteManager.sharedInstance.user
        let query = ExecutedeleteRoomPlayedMutation(idRoomUser: idRoomUser)
        
        self.isLoading.update(with: true)
        NetworkService.shared.apollo.perform(mutation: query) { [weak self] result in
            self?.isLoading.update(with: false)
            switch result {
            case .success(let value):
                debugPrint(value)
                self?.roomUpdated.update(with: true)
            case .failure(let error):
                debugPrint(error.localizedDescription)
            }
        }
    }
    
    
}
