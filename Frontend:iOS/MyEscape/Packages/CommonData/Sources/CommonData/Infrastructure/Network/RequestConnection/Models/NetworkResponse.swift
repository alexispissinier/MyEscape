import Foundation

struct NetworkResponse {
    private var service: RequestProtocol
    var headers: [String: Any]?
    var url: URL?
    var data: Data?
    var httpStatusCode: HTTPStatusCode = .unknownStatus
    var error: Error?

    var isStatusSuccess: Bool {
        [200, 201, 202, 203, 204, 205, 206].contains(httpStatusCode.rawValue)
    }

    init(data: Data?, response: URLResponse?, error: Error?, service: RequestProtocol) {
        self.data = data
        self.error = error
        url = response?.url
        self.service = service
        if let httpUrlResponse = response as? HTTPURLResponse {
            httpStatusCode = HTTPStatusCode(rawValue: httpUrlResponse.statusCode) ?? .unknownStatus
            headers = httpUrlResponse.allHeaderFields as? [String: Any]
        }
        if (error as NSError?)?.code == HTTPStatusCode.cancelRequest.rawValue {
            httpStatusCode = HTTPStatusCode.cancelRequest
        }
    }
}
