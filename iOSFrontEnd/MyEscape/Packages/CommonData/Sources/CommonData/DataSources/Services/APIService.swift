import Foundation

enum APIService: RequestProtocol {
    case generateOTP    
    case initMap
    case getSuggestion
    //For Prod Environment
    func commonHeaders() -> [String: String] {
        var headers = [String: String]()
        headers["Ocp-Apim-Subscription-Key"] = "bc19dcf13e754aed8f95ff7896072988"
        return headers
    }
    
    
    // MARK: - SWITCH_ENVIRONMENT
    // For Dev Environment
    
//    
//    func commonHeaders() -> [String: String] {
//        var headers = [String: String]()
//        headers["Ocp-Apim-Subscription-Key"] = "aada2cd75643490980a5e64827ed35ab"
//        return headers
//    }
}
