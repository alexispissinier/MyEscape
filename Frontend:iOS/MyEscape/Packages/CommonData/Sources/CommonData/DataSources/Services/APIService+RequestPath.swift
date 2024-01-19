import Foundation

extension APIService {
    func requestPath() -> RequestPath {
        switch self {
        case .generateOTP:
            return .init(method: .POST, endPoint: "/auth/sendVerificationCode")
        }
    }
}
