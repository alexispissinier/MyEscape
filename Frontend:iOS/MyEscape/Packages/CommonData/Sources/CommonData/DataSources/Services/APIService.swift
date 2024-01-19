import Foundation

enum APIService: RequestProtocol {
    case generateOTP    
    func commonHeaders() -> [String: String] {
        var headers = [String: String]()
//        if let token = LocalStorage.session?.authToken {
//            headers["Authorization"] = "Bearer \(token)"
//        }
        return headers
    }
}
