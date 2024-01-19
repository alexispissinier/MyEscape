import Foundation

struct BaseAPIResponse: Codable {
    let message: String?
    let status: Bool
}

struct ApiResponseMessage: Codable {
    let message: String?
}
