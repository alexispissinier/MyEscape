//
//  ProfileViewModel.swift
//  MyEscape
//
//  Created by Kshitij on 1/26/24.
//

import Foundation
import CommonData
import UIKit

protocol ProfileViewModelProtocol {
    var userName: String { get }
    var email: String { get }
    var image: String { get }
    func getManagementToken(completion: @escaping (String?) -> Void)
    func deleteUser(userId: String, managementToken: String, completion: @escaping (Bool) -> Void) 
}

class ProfileViewModel: ProfileViewModelProtocol {
    var userName: String = ""
    var email: String = ""
    var image: String = ""
    
    init(userImage: String?, name: String?, email: String?) {
        self.image = userImage ?? ""
        self.userName = name ?? ""
        self.email = email ?? ""
    }
    func getManagementToken(completion: @escaping (String?) -> Void) {
        let url = URL(string: "https://dev-bj2yzfekcc3lydv8.us.auth0.com/oauth/token")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "client_id": "n4WyKrXP4ijf6tWvUwBmT5WL59fY7bHN",
            "client_secret": "loIYs1zn2XcFIp3zMc0pYe-W-4ELxdkC_mNdoS8cDSn1Sb5Mk2zRKUkDqwsEo-9W",
            "audience": "https://dev-bj2yzfekcc3lydv8.us.auth0.com/api/v2/",
            "grant_type": "client_credentials"
        ]

        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data, error == nil else {
                print("Error fetching management token: \(error?.localizedDescription ?? "Unknown error")")
                completion(nil)
                return
            }

            if let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
               let token = json["access_token"] as? String {
                completion(token)
            } else {
                completion(nil)
            }
        }
        task.resume()
    }
    func deleteUser(userId: String, managementToken: String, completion: @escaping (Bool) -> Void) {
        let url = URL(string: "https://login.dev.myescapegame.fr/api/v2/users/\(userId)")!
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("Bearer \(managementToken)", forHTTPHeaderField: "Authorization")

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 204 {
                print("User deleted successfully")
                completion(true)
            } else {
                print("Failed to delete user")
                completion(false)
            }
        }
        task.resume()
    }


}
