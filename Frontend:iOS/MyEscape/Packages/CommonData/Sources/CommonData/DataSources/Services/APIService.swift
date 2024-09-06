import Foundation

enum APIService: RequestProtocol {
    case generateOTP    
    case initMap
    case getSuggestion
    func commonHeaders() -> [String: String] {
        var headers = [String: String]()
        headers["Ocp-Apim-Subscription-Key"] = "aada2cd75643490980a5e64827ed35ab"
        return headers
    }
}
