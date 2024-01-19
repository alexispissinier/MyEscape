struct APIResponse<T: Codable>: Codable {
    let status: Bool?
    let message: String?
    let data: T
}

struct APIStatusResponse: Codable {
    let status: Bool?
    let message: String?
}

public struct EmptyResponse: Codable {}

struct APIError: Codable {
    let validation: Validation?

    struct Validation: Codable {
        let error: Bool?
        let message: String?
        let code: Int?
    }
}
