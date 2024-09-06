import Foundation

extension APIService {
    func requestPath() -> RequestPath {
        switch self {
        case .generateOTP:
            return .init(method: .POST, endPoint: "/auth/sendVerificationCode")
        case .initMap:
            return .init(method: .POST, endPoint: "/search")
        case .getSuggestion:
            return .init(method: .POST, endPoint: "/suggest")
        }
    }
}
