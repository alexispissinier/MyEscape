import Foundation

struct Request: RequestProtocol {
    let method: RequestMethod
    let endPoint: String

    func commonHeaders() -> [String : String] {
        [:]
    }

    func requestPath() -> RequestPath {
        .init(method: method, endPoint: endPoint, url: nil)
    }

    func dateEncodingStrategy() -> JSONEncoder.DateEncodingStrategy? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        formatter.timeZone = .init(identifier: "UTC")
        return .formatted(formatter)
    }

    func dateDecodingStrategy() -> JSONDecoder.DateDecodingStrategy? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        formatter.timeZone = .init(identifier: "UTC")
        return .formatted(formatter)
    }
}
